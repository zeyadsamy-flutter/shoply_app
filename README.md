# Shoply

A single-screen product browsing app built with Flutter on the [DummyJSON](https://dummyjson.com/docs/products) products API. I built it to practice an API-backed screen end to end: fetching data, filtering and sorting it on the server, and managing screen state.

This is the home screen only. A learning project, not a complete store: no authentication, cart, checkout or order flow.

## Features

- Two-column product grid from `GET /products`, with image, title, rating and price.
- "Load more" reveals the next 8 products and the progress bar tracks how much of the result is on screen.
- Search debounced at 400 ms, calling `GET /products/search?q=...`, and resetting the view to the first 8 products.
- Category chips from `GET /products/category-list` with "All" first. Selecting one calls `GET /products/category/{name}` and resets search and sort.
- Sort by Recommended (rating, high to low), price low to high, price high to low, or title A to Z, applied on the server through `sortBy` and `order`.
- "Showing X of Y" header, plus loading, empty and error views with a retry button. Errors carry a message and a type, so the error view can show a matching icon.
- Cart badge that increments from the add button on a card. A counter, not a cart.

## Tech stack

| Package | Version | Used for |
| --- | --- | --- |
| `dio` | ^5.11.1 | HTTP client, base options, timeouts |
| `flutter_bloc` / `bloc` | ^9.1.1 / ^9.2.1 | Cubit state management |
| `equatable` | ^3.0.0 | Value equality for state |
| `flutter_lints` | ^6.0.0 | Lint rules |

Dart SDK: `^3.13.5`.

## Architecture

Feature-first structure, with the data layer split into services and a repository, and one Cubit per screen concern.

```text
HomeView (StatefulWidget)
  builds once in initState:
    ApiService(DioClient())
      -> ProductsService, CategoriesService
        -> ProductsRepo
          -> ProductGridCubit
```

- `core/network`: `DioClient` holds the base URL, headers and timeouts; `ApiService` exposes a single `get` method.
- `core/error`: `ApiResult` (sealed success/error with `when`), `ApiErrorModel`, and `ApiErrorHandler`, which maps a `DioException` to a message plus an error type.
- `data/services`: one service per endpoint group. Each builds its own query parameters, including the `select` list that keeps the payload to the fields the UI uses.
- `data/repo`: wraps service calls in `try/catch` and returns `ApiResult<T>`.
- `cubit`: `ProductGridCubit` owns search, sort, category, viewed count and products; `ProductSelectedCubit` holds the badge number.
- `presentation`: widgets read narrow slices with `context.select` and call cubits through `context.read<...>()`.

Request flow:

1. `HomeView.initState` builds the objects once and asks the Cubit for products and the category list.
2. A widget calls a Cubit method (`inputSearch`, `selectCategory`, `selectOption`).
3. The Cubit emits `loading`, awaits the repository, and after it returns emits `success` or `failure` from the `ApiResult`.
4. `updateViewedCount` is local: it changes `viewedCount` only, with no request and no loading state.
5. `ProductsSection` switches on status: loading, failure, empty or the grid.

## Notes on the implementation

**Fetch all, reveal in steps.** `_getSortParams` sends `limit: 0`, which DummyJSON treats as "return everything". "Load more" then raises `viewedCount` by 8, and the grid renders `min(products.length, viewedCount)`. Sorting stays on the server.

**One result type.** `ApiResult<T>` is sealed with `success` and `error` factories and a `when` method, so the Cubit handles both branches at the call site.

**Errors in one place.** `ApiErrorHandler` maps Dio exception types and status codes to a message and an `ApiErrorType`; the error view picks its icon from that type.

**Debounce.** Search waits 400 ms after the last keystroke, and `close()` cancels the pending timer so a queued debounce callback does not run after the Cubit is closed.

**State and wiring.** `ProductGridState` is immutable with `copyWith` and extends `Equatable` over all its fields, so two states with the same values compare equal. Dependencies are built in `HomeView.initState` and passed through constructors, with no service locator.

## Getting started

Requirements: Flutter stable with Dart `>= 3.13.5`. No API key, no `.env`, no assets. An internet connection is needed because all data comes from DummyJSON.

```bash
git clone https://github.com/zeyadsamy-flutter/shoply_app.git
cd shoply_app
flutter pub get
flutter run
```

Standard platform folders for Android, iOS, web, macOS, Windows and Linux are included.

`flutter test` runs the default template widget test, which still expects the counter app and has not been adapted to this project.

## Project structure

```text
lib/
  main.dart                    app entry
  core/constants/              base URL and endpoint paths
  core/network/                DioClient, ApiService
  core/error/                  ApiResult, ApiErrorModel, ApiErrorHandler
  features/home/cubit/         ProductGridCubit, state, badge cubit
  features/home/data/          ProductModel, services, ProductsRepo
  features/home/presentation/  HomeView, dependency wiring, widgets
```

## How it evolved

The commit history is the learning log:

1. Started with a hardcoded home UI, then added the categories endpoint and dynamic search and sorting.
2. Pulled the data layer apart: a Dio wrapper, then `ApiService`, then a service per endpoint group, then a repository returning `ApiResult`.
3. Rebuilt state management twice: a custom `InheritedNotifier` + `ValueNotifier` setup written without a package, then `flutter_bloc` with `Cubit`, immutable state, `copyWith` and `Equatable`.
4. Added error handling and async UI states, then migrated the last remaining controller to a Cubit.

## Boundaries

- Load more reveals products that were already fetched. It is not server pagination.
- No tests beyond the template one.
- The cart badge is a counter; the favorite and delete icons on the cards are visual only.
- No routing, no local persistence, no localization. UI strings are English, API error messages are Arabic.
- Only read endpoints are used, with no create, update or delete flow.

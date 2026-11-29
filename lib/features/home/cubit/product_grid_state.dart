import 'package:equatable/equatable.dart';
import 'package:shoply/core/error/api_error_model.dart';
import 'package:shoply/features/home/data/models/product_model.dart';

enum ProductStatus { initial, loading, success, failure }
enum CategoriesStatus { initial, loading, success, failure }

class ProductGridState extends Equatable {
  final ProductStatus _productStatus;
  final CategoriesStatus _categoriesStatus;
  final ApiErrorModel? _productError;
  final ApiErrorModel? _categoriesError;
  final String _selectedOption;
  final String _search;
  final String _defaultSelectedCategory;
  final int _viewedCount;
  final num _productsCount;
  final List<ProductModel> _products;
  final List<String> _categories;

  const ProductGridState({
    this._productStatus = ProductStatus.initial,
    this._categoriesStatus = CategoriesStatus.initial,
    this._productError,
    this._categoriesError,
    this._selectedOption = 'Recommended',
    this._search = "",
    this._defaultSelectedCategory = 'All',
    this._viewedCount = 8,
    this._productsCount = 0,
    this._products = const [],
    this._categories = const [],
  });
  // copy with
  ProductGridState copyWith({
    String? selectedOption,
    bool clearProductError  = false,
    bool clearCategoriesError  = false,
    ProductStatus? productStatus,
    CategoriesStatus? categoriesStatus,
    ApiErrorModel? productError,
    ApiErrorModel? categoriesError,
    String? search,
    String? selectedCategory,
    int? viewedCount,
    num? total,
    List<ProductModel>? products,
    List<String>? categories,
  }) {
    return ProductGridState(
      productStatus: productStatus ?? _productStatus,
      categoriesStatus: categoriesStatus ?? _categoriesStatus,
      productError: clearProductError ? null : (productError ?? _productError),
      categoriesError: clearCategoriesError ? null : (categoriesError ?? _categoriesError),
      selectedOption: selectedOption ?? _selectedOption,
      search: search ?? _search,
      defaultSelectedCategory: selectedCategory ?? _defaultSelectedCategory,
      viewedCount: viewedCount ?? _viewedCount,
      productsCount: total ?? _productsCount,
      products: products ?? _products,
      categories: categories ?? _categories,
    );
  }

  List<ProductModel> get products => List.unmodifiable(_products);
  List<String> get categories => List.unmodifiable(_categories);
  String get selectedOption => _selectedOption;
  String get search => _search;
  String get selectedCategory => _defaultSelectedCategory;
  int get viewedCount => _viewedCount;
  num get total => _productsCount;
  ProductStatus get productStatus => _productStatus;
  CategoriesStatus get categoriesStatus => _categoriesStatus;
  ApiErrorModel? get productError => _productError;
  ApiErrorModel? get categoriesError => _categoriesError;
  @override
  List<Object?> get props => [
    _productStatus,
    _categoriesStatus,
    _productError,
    _categoriesError,
    _selectedOption,
    _search,
    _defaultSelectedCategory,
    _viewedCount,
    _productsCount,
    _products,
    _categories,
  ];
}

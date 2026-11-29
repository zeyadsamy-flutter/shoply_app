import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shoply/features/home/cubit/product_grid_cubit.dart';
import 'package:shoply/features/home/cubit/product_grid_state.dart';
import 'package:shoply/features/home/presentation/widgets/categories_bar.dart';
import 'package:shoply/features/home/presentation/widgets/category_error_view.dart';
import 'package:shoply/features/home/presentation/widgets/empty_view.dart';
import 'package:shoply/features/home/presentation/widgets/loading_view.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final productStatus = context.select(
      (ProductGridCubit cubit) => cubit.state.categoriesStatus,
    );
    final isEmpty = context.select(
      (ProductGridCubit cubit) => cubit.state.categories.isEmpty,
    );

    return switch (productStatus) {
      CategoriesStatus.initial ||
      CategoriesStatus.loading => const LoadingView(),
      CategoriesStatus.failure => const CategoryErrorView(),
      CategoriesStatus.success =>
        isEmpty
            ? const EmptyView()
            : const CategoriesBar(), 
    };
  }
}

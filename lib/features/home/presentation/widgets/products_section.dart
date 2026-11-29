import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shoply/features/home/cubit/product_grid_cubit.dart';
import 'package:shoply/features/home/cubit/product_grid_state.dart';
import 'package:shoply/features/home/presentation/widgets/empty_view.dart';
import 'package:shoply/features/home/presentation/widgets/products_error_view.dart';
import 'package:shoply/features/home/presentation/widgets/products_grid.dart';
import 'package:shoply/features/home/presentation/widgets/loading_view.dart';

class ProductsSection extends StatelessWidget {
  const ProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final productStatus = context.select(
      (ProductGridCubit cubit) => cubit.state.productStatus,
    );
    final isEmpty = context.select(
      (ProductGridCubit cubit) => cubit.state.products.isEmpty,
    );

    return switch (productStatus) {
      ProductStatus.initial ||
      ProductStatus.loading => const LoadingView(),
      ProductStatus.failure => const ProductsErrorView(),
      ProductStatus.success =>
        isEmpty
            ? const EmptyView()
            : const ProductsGrid(), 
    };
  }
}

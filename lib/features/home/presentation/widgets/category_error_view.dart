import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shoply/core/error/api_error_model.dart';
import 'package:shoply/features/home/cubit/product_grid_cubit.dart';

class CategoryErrorView extends StatelessWidget {
  const CategoryErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    final error = context.select(
      (ProductGridCubit cubit) => cubit.state.categoriesError,
    );

    final IconData icon = switch (error?.errorType) {
      ApiErrorType.noInternet => Icons.wifi_off_rounded,
      ApiErrorType.timeout => Icons.access_time_rounded,
      ApiErrorType.serverError => Icons.cloud_off_rounded,
      _ => Icons.error_outline_rounded,
    };

    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.grey.shade400),
          const SizedBox(width: 8),
          Text(error?.message ?? 'حدث خطأ غير متوقع'),
          IconButton(
            onPressed: () {
              final cubit = context.read<ProductGridCubit>();
              cubit.getCategoryList();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}

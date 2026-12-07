import 'package:shoply/core/network/api_service.dart';
import 'package:shoply/core/network/dio_client.dart';
import 'package:shoply/features/home/cubit/product_grid_cubit.dart';
import 'package:shoply/features/home/data/repo/products_repo.dart';
import 'package:shoply/features/home/data/services/categories_service.dart';
import 'package:shoply/features/home/data/services/products_service.dart';

class DiContainer {
  static final DioClient _dioClient = DioClient();
  static final ApiService _apiService = ApiService(_dioClient);
  static ProductGridCubit productGridCubit() {
    final ProductsService productsService = ProductsService(
      apiService: _apiService,
    );
    final CategoriesService categoriesService = CategoriesService(
      apiService: _apiService,
    );
    final ProductsRepo productsRepo = ProductsRepo(
      productsService,
      categoriesService,
    );
    return ProductGridCubit(productsRepo: productsRepo);
  }
}


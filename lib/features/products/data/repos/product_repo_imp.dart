import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:pollo/core/networking/api_endpoints.dart';
import 'package:pollo/core/networking/api_failure.dart';
import 'package:pollo/core/networking/api_services.dart';
import 'package:pollo/features/products/data/models/product_model/product_model.dart';
import 'package:pollo/features/products/data/repos/product_repo.dart';

class ProductRepoImp implements ProductRepo {
  final ApiService apiService;

  ProductRepoImp({required this.apiService});
  @override
  Future<Either<Failure, List<ProductModel>>> getProducts(int id) async {
    try {
      final response =
          await apiService.get(endpoint: ApiEndpoints.getProducts(id));

      final List<ProductModel> products = (response.data['data'] as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();

      return right(products);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioException(e));
    } catch (e) {
      return left((ServerFailure(e.toString())));
    }
  }
}

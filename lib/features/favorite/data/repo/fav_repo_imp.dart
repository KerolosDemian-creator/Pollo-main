import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:pollo/core/networking/api_endpoints.dart';
import 'package:pollo/core/networking/api_failure.dart';
import 'package:pollo/core/networking/api_services.dart';
import 'package:pollo/features/favorite/data/models/wishlist_model/wishlist_model.dart';
import 'package:pollo/features/favorite/data/repo/fav_repo.dart';

class FavRepoImp implements FavRepo {
  final ApiService apiService;
  FavRepoImp({required this.apiService});

  @override
  Future<Either<Failure, WishlistModel>> addToFav(int productId) async {
    try {
      final response =
          await apiService.post(endpoint: ApiEndpoints.addToFav, data: {
        'product_id': productId,
      });
      return right(WishlistModel.fromJson(response.data));
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<WishlistModel>>> getFavProducts() async {
    try {
      final response =
          await apiService.get(endpoint: ApiEndpoints.getFavProducts);
      final List<WishlistModel> favProducts = [];
      for (var product in response.data['data']) {
        favProducts.add(WishlistModel.fromJson(product));
      }
      return right(favProducts);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromFav(int productId) async {
    try {
      await apiService.delete(endpoint: ApiEndpoints.removeFromFav(productId));
      return right(null);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}

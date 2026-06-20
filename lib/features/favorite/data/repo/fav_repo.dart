import 'package:dartz/dartz.dart';
import 'package:pollo/core/networking/api_failure.dart';
import 'package:pollo/features/favorite/data/models/wishlist_model/wishlist_model.dart';

abstract class FavRepo {
  Future<Either<Failure, void>> addToFav(int productId);
  Future<Either<Failure, void>> removeFromFav(int productId);
  Future<Either<Failure, List<WishlistModel>>> getFavProducts();
}

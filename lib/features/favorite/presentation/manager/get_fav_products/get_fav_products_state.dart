import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/favorite/data/models/wishlist_model/wishlist_model.dart';

part 'get_fav_products_state.freezed.dart';

@freezed
class GetFavProductsState with _$GetFavProductsState {
  const factory GetFavProductsState.initial() = _Initial;

  const factory GetFavProductsState.loading() = _Loading;

  const factory GetFavProductsState.success({
    required List<WishlistModel> products,
  }) = _Success;

  const factory GetFavProductsState.failure({
    required String error,
  }) = _Failure;
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/products/data/models/product_model/product_model.dart';

part 'wishlist_model.freezed.dart';
part 'wishlist_model.g.dart';

@freezed
abstract class WishlistModel with _$WishlistModel {
  const factory WishlistModel({
    required int id,
    required ProductModel product,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _WishlistModel;

  factory WishlistModel.fromJson(Map<String, dynamic> json) =>
      _$WishlistModelFromJson(json);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WishlistModel _$WishlistModelFromJson(Map<String, dynamic> json) =>
    _WishlistModel(
      id: (json['id'] as num).toInt(),
      product: ProductModel.fromJson(json['product'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$WishlistModelToJson(_WishlistModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product': instance.product,
      'created_at': instance.createdAt,
    };

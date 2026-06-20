// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductModel _$ProductModelFromJson(Map<String, dynamic> json) =>
    _ProductModel(
      id: (json['id'] as num).toInt(),
      image: json['image'] as String,
      gallery: (json['gallery'] as List<dynamic>?)
              ?.map((e) => GalleryModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      name: json['name'] as String,
      price: json['price'] as String,
      description: json['description'] as String,
      removeAt: json['remove_at'] as String?,
      merchant: json['merchant'] == null
          ? null
          : MerchantModel.fromJson(json['merchant'] as Map<String, dynamic>),
      categoryId: (json['category_id'] as num?)?.toInt(),
      reviewsAvgRating: (json['reviews_avg_rating'] as num?)?.toDouble(),
      category: const CategoryConverter().fromJson(json['category']),
      country: CountryModel.fromJson(json['country'] as Map<String, dynamic>),
      state: StateModel.fromJson(json['state'] as Map<String, dynamic>),
      city: CityModel.fromJson(json['city'] as Map<String, dynamic>),
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
      location: json['location'] == null
          ? null
          : LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$ProductModelToJson(_ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'gallery': instance.gallery,
      'name': instance.name,
      'price': instance.price,
      'description': instance.description,
      'remove_at': instance.removeAt,
      'merchant': instance.merchant,
      'category_id': instance.categoryId,
      'reviews_avg_rating': instance.reviewsAvgRating,
      'category': const CategoryConverter().toJson(instance.category),
      'country': instance.country,
      'state': instance.state,
      'city': instance.city,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'location': instance.location,
      'created_at': instance.createdAt,
    };

_CategoryDetailModel _$CategoryDetailModelFromJson(Map<String, dynamic> json) =>
    _CategoryDetailModel(
      id: (json['id'] as num).toInt(),
      image: json['image'] as String? ?? '',
      name: json['name'] as String,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$CategoryDetailModelToJson(
        _CategoryDetailModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'name': instance.name,
      'created_at': instance.createdAt,
    };

_GalleryModel _$GalleryModelFromJson(Map<String, dynamic> json) =>
    _GalleryModel(
      id: (json['id'] as num).toInt(),
      url: json['url'] as String,
    );

Map<String, dynamic> _$GalleryModelToJson(_GalleryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
    };

_CountryModel _$CountryModelFromJson(Map<String, dynamic> json) =>
    _CountryModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
      currencyCode: json['currency_code'] as String,
      emoji: json['emoji'] as String,
    );

Map<String, dynamic> _$CountryModelToJson(_CountryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'currency_code': instance.currencyCode,
      'emoji': instance.emoji,
    };

_StateModel _$StateModelFromJson(Map<String, dynamic> json) => _StateModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
    );

Map<String, dynamic> _$StateModelToJson(_StateModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_CityModel _$CityModelFromJson(Map<String, dynamic> json) => _CityModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      latitude: json['latitude'] as String?,
      longitude: json['longitude'] as String?,
    );

Map<String, dynamic> _$CityModelToJson(_CityModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    _LocationModel(
      lat: json['lat'],
      lng: json['lng'],
    );

Map<String, dynamic> _$LocationModelToJson(_LocationModel instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
    };

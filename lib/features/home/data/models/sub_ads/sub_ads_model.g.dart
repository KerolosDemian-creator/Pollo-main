// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_ads_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubAdsModel _$SubAdsModelFromJson(Map<String, dynamic> json) => _SubAdsModel(
      id: (json['id'] as num).toInt(),
      image: json['image'] as String,
      gallery: json['gallery'] as List<dynamic>? ?? const [],
      name: json['name'] as String,
      category:
          CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      mobile: json['mobile'] as String,
      countryId: (json['country_id'] as num?)?.toInt(),
      stateId: (json['state_id'] as num?)?.toInt(),
      cityId: (json['city_id'] as num?)?.toInt(),
      likesCount: (json['likes_count'] as num).toInt(),
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$SubAdsModelToJson(_SubAdsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'gallery': instance.gallery,
      'name': instance.name,
      'category': instance.category,
      'mobile': instance.mobile,
      'country_id': instance.countryId,
      'state_id': instance.stateId,
      'city_id': instance.cityId,
      'likes_count': instance.likesCount,
      'created_at': instance.createdAt,
    };

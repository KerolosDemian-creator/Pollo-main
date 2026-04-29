// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_level_categories_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TopLevelCategoriesModel _$TopLevelCategoriesModelFromJson(
        Map<String, dynamic> json) =>
    _TopLevelCategoriesModel(
      id: (json['id'] as num).toInt(),
      image: json['image'] as String,
      name: json['name'] as String,
      type: json['type'] as String?,
    );

Map<String, dynamic> _$TopLevelCategoriesModelToJson(
        _TopLevelCategoriesModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'name': instance.name,
      'type': instance.type,
    };

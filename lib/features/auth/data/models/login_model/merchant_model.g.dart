// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MerchantModel _$MerchantModelFromJson(Map<String, dynamic> json) =>
    _MerchantModel(
      id: (json['id'] as num).toInt(),
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      username: json['username'] as String?,
      rating: (json['reviews_avg_rating'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$MerchantModelToJson(_MerchantModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'phone': instance.phone,
      'email': instance.email,
      'username': instance.username,
      'reviews_avg_rating': instance.rating,
      'created_at': instance.createdAt.toIso8601String(),
    };

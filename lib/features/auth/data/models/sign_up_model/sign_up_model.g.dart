// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignUpModel _$SignUpModelFromJson(Map<String, dynamic> json) => _SignUpModel(
      code: (json['code'] as num).toInt(),
      merchant:
          MerchantModel.fromJson(json['merchant'] as Map<String, dynamic>),
      token: json['token'] as String,
    );

Map<String, dynamic> _$SignUpModelToJson(_SignUpModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'merchant': instance.merchant,
      'token': instance.token,
    };

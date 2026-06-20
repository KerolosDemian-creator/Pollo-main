import 'package:freezed_annotation/freezed_annotation.dart';

part 'merchant_model.freezed.dart';
part 'merchant_model.g.dart';

@freezed
abstract class MerchantModel with _$MerchantModel {
  const factory MerchantModel({
    required int id,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    String? phone,
    String? email,
    String? username,
    @JsonKey(name: 'reviews_avg_rating') required double rating,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _MerchantModel;

  factory MerchantModel.fromJson(Map<String, dynamic> json) =>
      _$MerchantModelFromJson(json);
}

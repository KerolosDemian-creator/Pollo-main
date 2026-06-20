import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/home/data/models/category_model/category_model.dart';

part 'sub_ads_model.freezed.dart';
part 'sub_ads_model.g.dart';

@freezed
abstract class SubAdsModel with _$SubAdsModel {
  const factory SubAdsModel({
    required int id,
    required String image,
    @Default([]) List<dynamic> gallery,
    required String name,
    required CategoryModel category,
    required String mobile,
    @JsonKey(name: 'country_id') int? countryId,
    @JsonKey(name: 'state_id') int? stateId,
    @JsonKey(name: 'city_id') int? cityId,
    @JsonKey(name: 'likes_count') required int likesCount,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _SubAdsModel;

  factory SubAdsModel.fromJson(Map<String, dynamic> json) =>
      _$SubAdsModelFromJson(json);
}

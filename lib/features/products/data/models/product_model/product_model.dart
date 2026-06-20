import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/auth/data/models/login_model/merchant_model.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

class CategoryConverter
    implements JsonConverter<CategoryDetailModel?, dynamic> {
  const CategoryConverter();

  @override
  CategoryDetailModel? fromJson(dynamic json) {
    if (json == null) return null;

    if (json is String) {
      return CategoryDetailModel(id: 0, image: '', name: json);
    }

    if (json is Map<String, dynamic>) {
      return CategoryDetailModel.fromJson(json);
    }

    return null;
  }

  @override
  dynamic toJson(CategoryDetailModel? object) {
    return object?.toJson();
  }
}

@freezed
abstract class ProductModel with _$ProductModel {
  const factory ProductModel({
    required int id,
    required String image,
    @Default([]) List<GalleryModel> gallery,
    required String name,
    required String price,
    required String description,
    @JsonKey(name: 'remove_at') String? removeAt,
    MerchantModel? merchant,
    @JsonKey(name: 'category_id') int? categoryId,
    @JsonKey(name: 'reviews_avg_rating')
    double?
        reviewsAvgRating, // 👈 تم إضافة الـ Rating هنا كـ num لتفادي مشاكل الـ int/double
    @CategoryConverter() CategoryDetailModel? category,
    required CountryModel country,
    required StateModel state,
    required CityModel city,
    String? latitude,
    String? longitude,
    LocationModel? location,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}

@freezed
abstract class CategoryDetailModel with _$CategoryDetailModel {
  const factory CategoryDetailModel({
    required int id,
    @Default('') String image,
    required String name,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _CategoryDetailModel;

  factory CategoryDetailModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryDetailModelFromJson(json);
}

@freezed
abstract class GalleryModel with _$GalleryModel {
  const factory GalleryModel({
    required int id,
    required String url,
  }) = _GalleryModel;

  factory GalleryModel.fromJson(Map<String, dynamic> json) =>
      _$GalleryModelFromJson(json);
}

@freezed
abstract class CountryModel with _$CountryModel {
  const factory CountryModel({
    required int id,
    required String name,
    required String code,
    @JsonKey(name: 'currency_code') required String currencyCode,
    required String emoji,
  }) = _CountryModel;

  factory CountryModel.fromJson(Map<String, dynamic> json) =>
      _$CountryModelFromJson(json);
}

@freezed
abstract class StateModel with _$StateModel {
  const factory StateModel({
    required int id,
    required String name,
  }) = _StateModel;

  factory StateModel.fromJson(Map<String, dynamic> json) =>
      _$StateModelFromJson(json);
}

@freezed
abstract class CityModel with _$CityModel {
  const factory CityModel({
    required int id,
    required String name,
    String? latitude,
    String? longitude,
  }) = _CityModel;

  factory CityModel.fromJson(Map<String, dynamic> json) =>
      _$CityModelFromJson(json);
}

@freezed
abstract class LocationModel with _$LocationModel {
  const factory LocationModel({
    dynamic lat,
    dynamic lng,
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);
}

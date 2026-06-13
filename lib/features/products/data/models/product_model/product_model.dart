import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/auth/data/models/login_model/merchant_model.dart';
import 'package:pollo/features/home/data/models/category_model/category_model.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required int id,
    required String image,
    @Default([]) List<GalleryModel> gallery,
    required String name,
    required String price,
    required String description,
    @JsonKey(name: 'remove_at') required String removeAt,
    MerchantModel? merchant,
    required CategoryModel category,
    required CountryModel country,
    required StateModel state,
    required CityModel city,
    String? latitude,
    String? longitude,
    required LocationModel location,
    @JsonKey(name: 'created_at') required String createdAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  @override
  // TODO: implement category
  CategoryModel get category => throw UnimplementedError();

  @override
  // TODO: implement city
  CityModel get city => throw UnimplementedError();

  @override
  // TODO: implement country
  CountryModel get country => throw UnimplementedError();

  @override
  // TODO: implement createdAt
  String get createdAt => throw UnimplementedError();

  @override
  // TODO: implement description
  String get description => throw UnimplementedError();

  @override
  // TODO: implement gallery
  List<GalleryModel> get gallery => throw UnimplementedError();

  @override
  // TODO: implement id
  int get id => throw UnimplementedError();

  @override
  // TODO: implement image
  String get image => throw UnimplementedError();

  @override
  // TODO: implement latitude
  String? get latitude => throw UnimplementedError();

  @override
  // TODO: implement location
  LocationModel get location => throw UnimplementedError();

  @override
  // TODO: implement longitude
  String? get longitude => throw UnimplementedError();

  @override
  // TODO: implement merchant
  MerchantModel? get merchant => throw UnimplementedError();

  @override
  // TODO: implement name
  String get name => throw UnimplementedError();

  @override
  // TODO: implement price
  String get price => throw UnimplementedError();

  @override
  // TODO: implement removeAt
  String get removeAt => throw UnimplementedError();

  @override
  // TODO: implement state
  StateModel get state => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}

@freezed
class GalleryModel with _$GalleryModel {
  const factory GalleryModel({
    required int id,
    required String url,
  }) = _GalleryModel;

  factory GalleryModel.fromJson(Map<String, dynamic> json) =>
      _$GalleryModelFromJson(json);

  @override
  // TODO: implement id
  int get id => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }

  @override
  // TODO: implement url
  String get url => throw UnimplementedError();
}

@freezed
class CountryModel with _$CountryModel {
  const factory CountryModel({
    required int id,
    required String name,
    required String code,
    @JsonKey(name: 'currency_code') required String currencyCode,
    required String emoji,
  }) = _CountryModel;

  factory CountryModel.fromJson(Map<String, dynamic> json) =>
      _$CountryModelFromJson(json);

  @override
  // TODO: implement code
  String get code => throw UnimplementedError();

  @override
  // TODO: implement currencyCode
  String get currencyCode => throw UnimplementedError();

  @override
  // TODO: implement emoji
  String get emoji => throw UnimplementedError();

  @override
  // TODO: implement id
  int get id => throw UnimplementedError();

  @override
  // TODO: implement name
  String get name => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}

@freezed
class StateModel with _$StateModel {
  const factory StateModel({
    required int id,
    required String name,
  }) = _StateModel;

  factory StateModel.fromJson(Map<String, dynamic> json) =>
      _$StateModelFromJson(json);

  @override
  // TODO: implement id
  int get id => throw UnimplementedError();

  @override
  // TODO: implement name
  String get name => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}

@freezed
class CityModel with _$CityModel {
  const factory CityModel({
    required int id,
    required String name,
  }) = _CityModel;

  factory CityModel.fromJson(Map<String, dynamic> json) =>
      _$CityModelFromJson(json);

  @override
  // TODO: implement id
  int get id => throw UnimplementedError();

  @override
  // TODO: implement name
  String get name => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}

@freezed
class LocationModel with _$LocationModel {
  const factory LocationModel({
    String? lat,
    String? lng,
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  @override
  // TODO: implement lat
  String? get lat => throw UnimplementedError();

  @override
  // TODO: implement lng
  String? get lng => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}

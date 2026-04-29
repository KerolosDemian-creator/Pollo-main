import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/home/data/models/category_model/category_model.dart';

part 'sub_ads_model.freezed.dart';
part 'sub_ads_model.g.dart';

@freezed
class SubAdsModel with _$SubAdsModel {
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

  @override
  // TODO: implement category
  CategoryModel get category => throw UnimplementedError();

  @override
  // TODO: implement cityId
  int? get cityId => throw UnimplementedError();

  @override
  // TODO: implement countryId
  int? get countryId => throw UnimplementedError();

  @override
  // TODO: implement createdAt
  String get createdAt => throw UnimplementedError();

  @override
  // TODO: implement gallery
  List<dynamic> get gallery => throw UnimplementedError();

  @override
  // TODO: implement id
  int get id => throw UnimplementedError();

  @override
  // TODO: implement image
  String get image => throw UnimplementedError();

  @override
  // TODO: implement likesCount
  int get likesCount => throw UnimplementedError();

  @override
  // TODO: implement mobile
  String get mobile => throw UnimplementedError();

  @override
  // TODO: implement name
  String get name => throw UnimplementedError();

  @override
  // TODO: implement stateId
  int? get stateId => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }
}

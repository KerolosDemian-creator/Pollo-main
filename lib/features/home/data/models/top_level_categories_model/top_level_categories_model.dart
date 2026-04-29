import 'package:freezed_annotation/freezed_annotation.dart';

part 'top_level_categories_model.freezed.dart';
part 'top_level_categories_model.g.dart';

@freezed
class TopLevelCategoriesModel with _$TopLevelCategoriesModel {
  const factory TopLevelCategoriesModel({
    required int id,
    required String image,
    required String name,
    String? type,
  }) = _TopLevelCategoriesModel;

  factory TopLevelCategoriesModel.fromJson(Map<String, dynamic> json) =>
      _$TopLevelCategoriesModelFromJson(json);

  @override
  // TODO: implement id
  int get id => throw UnimplementedError();

  @override
  // TODO: implement image
  String get image => throw UnimplementedError();

  @override
  // TODO: implement name
  String get name => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }

  @override
  // TODO: implement type
  String? get type => throw UnimplementedError();
}

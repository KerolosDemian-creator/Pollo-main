import 'package:freezed_annotation/freezed_annotation.dart';

part 'top_level_categories_model.freezed.dart';
part 'top_level_categories_model.g.dart';

@freezed
abstract class TopLevelCategoriesModel with _$TopLevelCategoriesModel {
  const factory TopLevelCategoriesModel({
    required int id,
    required String image,
    required String name,
    String? type,
  }) = _TopLevelCategoriesModel;

  factory TopLevelCategoriesModel.fromJson(Map<String, dynamic> json) =>
      _$TopLevelCategoriesModelFromJson(json);
}

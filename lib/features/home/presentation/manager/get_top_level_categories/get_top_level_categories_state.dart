import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/home/data/models/top_level_categories_model/top_level_categories_model.dart';

part 'get_top_level_categories_state.freezed.dart';

@freezed
class GetTopLevelCategoriesState with _$GetTopLevelCategoriesState {
  const factory GetTopLevelCategoriesState.initial() = _Initial;
  const factory GetTopLevelCategoriesState.loading() = _Loading;
  const factory GetTopLevelCategoriesState.success(
    List<TopLevelCategoriesModel> categories,
  ) = _Success;
  const factory GetTopLevelCategoriesState.error(String message) = _Error;
}

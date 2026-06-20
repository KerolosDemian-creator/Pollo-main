import 'package:freezed_annotation/freezed_annotation.dart';

part 'delete_fav_product_state.freezed.dart';

@freezed
class DeleteFavProductState with _$DeleteFavProductState {
  const factory DeleteFavProductState.initial() = _Initial;

  const factory DeleteFavProductState.loading() = _Loading;

  const factory DeleteFavProductState.success() = _Success;

  const factory DeleteFavProductState.failure({
    required String error,
  }) = _Failure;
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'fav_state.freezed.dart';

@freezed
class FavState with _$FavState {
  const factory FavState.initial() = _Initial;

  const factory FavState.loading() = _Loading;

  const factory FavState.success() = _Success;

  const factory FavState.failure({
    required String error,
  }) = _Failure;
}

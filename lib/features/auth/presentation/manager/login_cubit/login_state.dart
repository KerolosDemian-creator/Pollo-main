import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/auth/data/models/login_model/login_model.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;

  const factory LoginState.loading() = _Loading;

  const factory LoginState.success(LoginModel data) = _Success;

  const factory LoginState.error(String message) = _Error;
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_otp_state.freezed.dart';

@freezed
class SendOtpState with _$SendOtpState {
  const factory SendOtpState.initial() = _Initial;

  const factory SendOtpState.loading() = _Loading;

  const factory SendOtpState.success({
    required String message,
  }) = _Success;

  const factory SendOtpState.error({
    required String error,
  }) = _Error;
}

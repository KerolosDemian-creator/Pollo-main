import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/auth/data/models/login_model/merchant_model.dart';

part 'sign_up_model.freezed.dart';
part 'sign_up_model.g.dart';

@freezed
abstract class SignUpModel with _$SignUpModel {
  const factory SignUpModel({
    required int code,
    required MerchantModel merchant,
    required String token,
  }) = _SignUpModel;

  factory SignUpModel.fromJson(Map<String, dynamic> json) =>
      _$SignUpModelFromJson(json);
}

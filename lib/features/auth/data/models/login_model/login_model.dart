import 'package:freezed_annotation/freezed_annotation.dart';
import 'merchant_model.dart';

part 'login_model.freezed.dart';
part 'login_model.g.dart';

@freezed
class LoginModel with _$LoginModel {
  const factory LoginModel({
    required int code,
    required MerchantModel merchant,
    required String token,
  }) = _LoginModel;

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  @override
  // TODO: implement code
  int get code => throw UnimplementedError();

  @override
  // TODO: implement merchant
  MerchantModel get merchant => throw UnimplementedError();

  @override
  Map<String, dynamic> toJson() {
    // TODO: implement toJson
    throw UnimplementedError();
  }

  @override
  // TODO: implement token
  String get token => throw UnimplementedError();
}

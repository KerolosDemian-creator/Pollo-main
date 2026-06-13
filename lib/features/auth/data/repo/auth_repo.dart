import 'package:dartz/dartz.dart';
import 'package:pollo/core/networking/api_failure.dart';
import 'package:pollo/features/auth/data/models/forget_model/forget_model.dart';
import 'package:pollo/features/auth/data/models/login_model/login_model.dart';
import 'package:pollo/features/auth/data/models/sign_up_model/sign_up_model.dart';

abstract class AuthRepo {
  Future<Either<Failure, LoginModel>> login({
    required String identifier,
    required String password,
  });
  Future<Either<Failure, SignUpModel>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    String? phone,
  });
  Future<Either<Failure, ForgetModel>> sentOtp({required String email});
}

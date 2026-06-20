import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:pollo/core/networking/api_endpoints.dart';
import 'package:pollo/core/networking/api_failure.dart';
import 'package:pollo/core/networking/api_services.dart';
import 'package:pollo/core/shared_pref/shared_pref_helper.dart';
import 'package:pollo/features/auth/data/models/forget_model/forget_model.dart';
import 'package:pollo/features/auth/data/models/login_model/login_model.dart';
import 'package:pollo/features/auth/data/models/sign_up_model/sign_up_model.dart';
import 'package:pollo/features/auth/data/repo/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiService apiService;
  AuthRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, LoginModel>> login({
    required String identifier,
    required String password,
  }) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.login,
        data: {"identifier": identifier, "password": password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final loginModel = LoginModel.fromJson(response.data);

        await SharedPrefHelper.setData(
          key: 'token',
          value: loginModel.token,
        );

        return right(loginModel);
      } else {
        return left(ServerFailure.fromResponse(
          statusCode: response.statusCode ?? 500,
          data: response.data,
        ));
      }
    } on DioException catch (e) {
      return left(ServerFailure.fromDioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SignUpModel>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    String? phone,
  }) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.signUp,
        data: {
          "first_name": firstName,
          "last_name": lastName,
          "email": email,
          "password": password,
          "phone": phone,
          "password_confirmation": confirmPassword,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return right(SignUpModel.fromJson(response.data));
      } else {
        return left(ServerFailure.fromResponse(
          statusCode: response.statusCode ?? 500,
          data: response.data,
        ));
      }
    } on DioException catch (e) {
      return left(ServerFailure.fromDioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ForgetModel>> sentOtp({required String email}) async {
    try {
      final response = await apiService
          .post(endpoint: ApiEndpoints.sendOtp, data: {'email': email});
      if (response.statusCode == 200 || response.statusCode == 201) {
        return right(ForgetModel.fromJson(response.data));
      } else {
        return left(ServerFailure.fromResponse(
            statusCode: response.statusCode ?? 500, data: response.data));
      }
    } on DioException catch (e) {
      return left(ServerFailure.fromDioException(e));
    } catch (e) {
      return left((ServerFailure(e.toString())));
    }
  }
}

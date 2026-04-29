import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/core/networking/api_failure.dart';
import 'package:pollo/features/auth/data/models/login_model/login_model.dart';
import 'package:pollo/features/auth/data/repo/auth_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepo authRepo;

  LoginCubit({required this.authRepo}) : super(const LoginState.initial());

  Future<void> login({
    required String identifier,
    required String password,
  }) async {
    emit(const LoginState.loading());

    final result = await authRepo.login(
      identifier: identifier,
      password: password,
    );

    result.fold(
      (Failure error) {
        emit(LoginState.error(error.message));
      },
      (LoginModel data) {
        emit(LoginState.success(data));
      },
    );
  }
}

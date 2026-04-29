import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/core/networking/api_failure.dart';
import 'package:pollo/features/auth/data/models/sign_up_model/sign_up_model.dart';
import 'package:pollo/features/auth/data/repo/auth_repo.dart';
import 'package:pollo/features/auth/presentation/manager/sign_up_cubit/sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final AuthRepo authRepo;

  SignUpCubit({required this.authRepo}) : super(const SignUpState.initial());

  Future<void> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    String? phone,
  }) async {
    emit(const SignUpState.loading());

    final result = await authRepo.signUp(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
      phone: phone,
      confirmPassword: confirmPassword,
    );

    result.fold(
      (Failure error) {
        emit(SignUpState.error(error.message));
      },
      (SignUpModel data) async {
        emit(SignUpState.success(data));
      },
    );
  }
}

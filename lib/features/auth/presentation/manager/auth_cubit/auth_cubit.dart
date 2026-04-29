import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  void togglePasswordObscure() {
    obscurePassword = !obscurePassword;
    emit(TextObscureChanged());
  }

  void toggleConfirmPasswordObscure() {
    obscureConfirmPassword = !obscureConfirmPassword;
    emit(TextObscureChanged());
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/core/di/service_locator.dart';
import 'package:pollo/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/send_otp_cubit/send_otp_cubit.dart';
import 'package:pollo/features/auth/presentation/views/widgets/forget_password/forget_password_body.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<AuthCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<SendOtpCubit>(),
        ),
      ],
      child: const Scaffold(
        body: SingleChildScrollView(
          child: ForgetPasswordBody(),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/core/di/service_locator.dart';
import 'package:pollo/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/send_otp_cubit/send_otp_cubit.dart';
import 'package:pollo/features/auth/presentation/views/widgets/verify_otp/verify_otp_body.dart';

class VerifyOtpView extends StatelessWidget {
  const VerifyOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    final String email = ModalRoute.of(context)!.settings.arguments as String;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<AuthCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<SendOtpCubit>(),
        ),
      ],
      child: Scaffold(
        body: SingleChildScrollView(
          child: VerifyOtpBody(
            email: email,
          ),
        ),
      ),
    );
  }
}

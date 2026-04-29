import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/core/di/service_locator.dart';
import 'package:pollo/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:pollo/features/auth/presentation/views/widgets/sign_up/sign_up_body.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<AuthCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<SignUpCubit>(),
        ),
      ],
      child: const Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: SignUpBody(),
          ),
        ),
      ),
    );
  }
}

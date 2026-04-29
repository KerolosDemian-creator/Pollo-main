import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pollo/core/helpers/extensions.dart';
import 'package:pollo/core/helpers/locale_keys.dart';
import 'package:pollo/core/helpers/validation/app_validator.dart';
import 'package:pollo/core/resources/assets.dart';
import 'package:pollo/core/resources/colors.dart';
import 'package:pollo/core/resources/styles.dart';
import 'package:pollo/core/routing/routes.dart';
import 'package:pollo/core/widgets/app_button.dart';
import 'package:pollo/core/widgets/app_text_field.dart';
import 'package:pollo/core/widgets/gradient_text.dart';
import 'package:pollo/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/login_cubit/login_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/login_cubit/login_state.dart';

class SignInForm extends StatelessWidget {
  SignInForm({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final AuthCubit cubit = context.read<AuthCubit>();
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        state.whenOrNull(
          loading: () {},
          success: (data) {
            context.pushReplacementNamed(Routes.bottomNav);
          },
          error: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message)),
            );
          },
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        return Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppTextField(
                title: context.tr(LocaleKeys.email),
                hintText: context.tr(LocaleKeys.enterYourEmail),
                keyboardType: TextInputType.emailAddress,
                suffixIcon: SvgPicture.asset(AppSvgs.email),
                validator: (value) =>
                    AppValidator.validateEmail(context, value),
                controller: emailController,
              ),
              16.verticalSpace,
              BlocBuilder<AuthCubit, AuthState>(
                buildWhen: (previous, current) => current is TextObscureChanged,
                builder: (context, state) {
                  return AppTextField(
                    title: context.tr(LocaleKeys.password),
                    hintText: context.tr(LocaleKeys.enterYourPassword),
                    keyboardType: TextInputType.visiblePassword,
                    suffixIcon: GestureDetector(
                      onTap: () => cubit.togglePasswordObscure(),
                      child: SvgPicture.asset(AppSvgs.eye),
                    ),
                    validator: (value) =>
                        AppValidator.validateEmptyField(context, value),
                    obscureText: cubit.obscurePassword,
                    controller: passwordController,
                  );
                },
              ),
              8.verticalSpace,
              GestureDetector(
                onTap: () => context.pushNamed(Routes.forgetPassword),
                child: GradientText(
                  context.tr(LocaleKeys.forgetPassword),
                  style: TextStyles.style14SemiBold(),
                ),
              ),
              24.verticalSpace,
              Column(
                children: [
                  AppButton(
                    title: isLoading
                        ? "Loading..."
                        : context.tr(LocaleKeys.signIn),
                    onTap: isLoading
                        ? null
                        : () {
                            if (formKey.currentState!.validate()) {
                              context.read<LoginCubit>().login(
                                    identifier: emailController.text.trim(),
                                    password: passwordController.text.trim(),
                                  );
                            }
                          },
                  ),
                  16.verticalSpace,
                  GestureDetector(
                    onTap: () {
                      context.pushNamed(Routes.signUp);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 4.w,
                      children: [
                        Text(
                          context.tr(LocaleKeys.dontHaveAccount),
                          style: TextStyles.style14Medium(
                              color: AppColors.secondaryText),
                        ),
                        GradientText(
                          context.tr(LocaleKeys.signUp),
                          style: TextStyles.style16SemiBold(),
                        )
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        );
      },
    );
  }
}

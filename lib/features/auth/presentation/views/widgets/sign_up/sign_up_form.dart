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
import 'package:pollo/features/auth/presentation/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/sign_up_cubit/sign_up_state.dart';

class SignUpForm extends StatelessWidget {
  SignUpForm({super.key});
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final AuthCubit cubit = context.read<AuthCubit>();
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (data) {
            context.pushReplacementNamed(Routes.bottomNav);
          },
          error: (msg) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(msg)),
            );
          },
        );
      },
      builder: (context, state) {
        return Form(
          key: formKey,
          child: Column(
            spacing: 16.h,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppTextField(
                title: context.tr(LocaleKeys.firstName),
                hintText: context.tr(LocaleKeys.enterYourName),
                keyboardType: TextInputType.name,
                suffixIcon: SvgPicture.asset(AppSvgs.person),
                validator: (value) =>
                    AppValidator.validateEmptyField(context, value),
                controller: firstNameController,
              ),
              AppTextField(
                title: context.tr(LocaleKeys.lastName),
                hintText: context.tr(LocaleKeys.enterYourName),
                keyboardType: TextInputType.name,
                suffixIcon: SvgPicture.asset(AppSvgs.person),
                validator: (value) =>
                    AppValidator.validateEmptyField(context, value),
                controller: lastNameController,
              ),
              AppTextField(
                title: context.tr(LocaleKeys.email),
                hintText: context.tr(LocaleKeys.enterYourEmail),
                keyboardType: TextInputType.emailAddress,
                suffixIcon: SvgPicture.asset(AppSvgs.email),
                validator: (value) =>
                    AppValidator.validateEmail(context, value),
                controller: emailController,
              ),
              AppTextField(
                title: context.tr(LocaleKeys.phone),
                hintText: context
                    .tr(LocaleKeys.enterValidPhone), //  مش enterYourEmail
                keyboardType: TextInputType.number,
                suffixIcon: SvgPicture.asset(AppSvgs.phone), //  مش email
                validator: (value) =>
                    AppValidator.validatePhone(context, value),
                controller: phoneController,
              ),
              //  Password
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
              // Confirm Password
              BlocBuilder<AuthCubit, AuthState>(
                buildWhen: (previous, current) => current is TextObscureChanged,
                builder: (context, state) {
                  return AppTextField(
                    title: context.tr(LocaleKeys.confirmPassword),
                    hintText: context.tr(LocaleKeys.confirmPassword),
                    keyboardType: TextInputType.visiblePassword,
                    suffixIcon: GestureDetector(
                      onTap: () => cubit.toggleConfirmPasswordObscure(),
                      child: SvgPicture.asset(AppSvgs.eye),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return context.tr(LocaleKeys.requiredValue);
                      }
                      if (value != passwordController.text) {
                        return context.tr(LocaleKeys.passwordMismatch);
                      }
                      return null;
                    },
                    obscureText: cubit.obscureConfirmPassword,
                    controller: confirmPasswordController,
                  );
                },
              ),
              24.verticalSpace,

              Column(
                children: [
                  AppButton(
                    title: context.tr(LocaleKeys.signUp),
                    isLoading: state.maybeWhen(
                      loading: () => true,
                      orElse: () => false,
                    ),
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        context.read<SignUpCubit>().signUp(
                              email: emailController.text,
                              phone: phoneController.text,
                              password: passwordController.text,
                              firstName: firstNameController.text,
                              lastName: lastNameController.text,
                              confirmPassword: confirmPasswordController.text,
                            );
                      }
                    },
                  ),
                  16.verticalSpace,
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 4.w,
                      children: [
                        Text(
                          context.tr(LocaleKeys.haveAccount),
                          style: TextStyles.style14Medium(
                              color: AppColors.secondaryText),
                        ),
                        GradientText(
                          context.tr(LocaleKeys.signIn),
                          style: TextStyles.style16SemiBold(),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}

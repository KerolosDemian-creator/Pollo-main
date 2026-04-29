import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pollo/core/helpers/locale_keys.dart';
import 'package:pollo/core/helpers/validation/app_validator.dart';
import 'package:pollo/core/resources/assets.dart';
import 'package:pollo/core/widgets/app_text_field.dart';
import 'package:pollo/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';

class ResetPasswordForm extends StatelessWidget {
  ResetPasswordForm({super.key});
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final AuthCubit cubit = context.read<AuthCubit>();
    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (previous, current) => current is TextObscureChanged,
      builder: (context, state) {
        return Form(
          key: formKey,
          child: Column(
            spacing: 16.h,
            children: [
              AppTextField(
                title: context.tr(LocaleKeys.newPassword),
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
              ),
              AppTextField(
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
              ),
            ],
          ),
        );
      },
    );
  }
}

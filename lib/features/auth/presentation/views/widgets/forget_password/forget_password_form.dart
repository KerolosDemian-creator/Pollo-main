import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pollo/core/helpers/extensions.dart';
import 'package:pollo/core/helpers/locale_keys.dart';
import 'package:pollo/core/helpers/validation/app_validator.dart';
import 'package:pollo/core/resources/assets.dart';
import 'package:pollo/core/routing/routes.dart';
import 'package:pollo/core/widgets/app_button.dart';
import 'package:pollo/core/widgets/app_text_field.dart';
import 'package:pollo/core/widgets/custom_skeleton_card.dart';
import 'package:pollo/features/auth/presentation/manager/send_otp_cubit/send_otp_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/send_otp_cubit/send_otp_state.dart';

class ForgetPasswordForm extends StatelessWidget {
  ForgetPasswordForm({super.key});
  final emailController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SendOtpCubit, SendOtpState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(message)),
            );

            context.pushReplacementNamed(Routes.verifyOtp,
                arguments: emailController.text);
          },
          error: (error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(error)),
            );
          },
        );
      },
      builder: (context, state) {
        return Form(
          key: formkey,
          child: Column(
            children: [
              AppTextField(
                title: context.tr(LocaleKeys.email),
                hintText: context.tr(LocaleKeys.enterYourEmail),
                keyboardType: TextInputType.emailAddress,
                suffixIcon: SvgPicture.asset(AppSvgs.email),
                validator: (value) =>
                    AppValidator.validateEmail(context, value),
                useGradientBorders: false,
                isFilled: true,
                controller: emailController,
              ),
              const SizedBox(height: 20),
              state.maybeWhen(
                loading: () => const CustomSkeletonCard(
                    width: double.infinity, height: double.infinity),
                orElse: () => AppButton(
                  title: context.tr(LocaleKeys.continue_),
                  onTap: () {
                    if (formkey.currentState!.validate()) {
                      context.read<SendOtpCubit>().sendOtp(
                            email: emailController.text,
                          );
                    }
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

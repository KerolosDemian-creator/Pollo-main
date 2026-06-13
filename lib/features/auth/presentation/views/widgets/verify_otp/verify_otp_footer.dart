import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/helpers/extensions.dart';
import 'package:pollo/core/helpers/locale_keys.dart';
import 'package:pollo/core/resources/colors.dart';
import 'package:pollo/core/resources/styles.dart';
import 'package:pollo/core/routing/routes.dart';
import 'package:pollo/core/widgets/app_button.dart';
import 'package:pollo/core/widgets/custom_skeleton_card.dart';
import 'package:pollo/core/widgets/gradient_text.dart';
import 'package:pollo/features/auth/presentation/manager/send_otp_cubit/send_otp_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/send_otp_cubit/send_otp_state.dart';

class VerifyOtpFooter extends StatelessWidget {
  const VerifyOtpFooter({super.key, required this.email});
  final String email;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SendOtpCubit, SendOtpState>(
      listener: (context, state) {
        state.when(
            initial: () => const CustomSkeletonCard(
                width: double.infinity, height: double.infinity),
            loading: () => const CustomSkeletonCard(
                width: double.infinity, height: double.infinity),
            success: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
            error: (String error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(error)),
              );
            });
      },
      builder: (context, state) {
        return BlocBuilder<SendOtpCubit, SendOtpState>(
          builder: (context, state) {
            return Column(
              spacing: 16.h,
              children: [
                AppButton(
                  title: context.tr(LocaleKeys.verify),
                  onTap: () {
                    context.pushReplacementNamed(Routes.resetPassword);
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 4.w,
                  children: [
                    Text(
                      context.tr(LocaleKeys.didntReceiveCode),
                      style: TextStyles.style14Medium(
                          color: AppColors.secondaryText),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.read<SendOtpCubit>().sendOtp(email: email);
                      },
                      child: GradientText(
                        context.tr(LocaleKeys.resend),
                        style: TextStyles.style16SemiBold(),
                      ),
                    )
                  ],
                )
              ],
            );
          },
        );
      },
    );
  }
}

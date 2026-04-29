import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/features/auth/presentation/views/widgets/sign_up/sign_up_form.dart';
import 'package:pollo/features/auth/presentation/views/widgets/sign_up/sign_up_header.dart';
import 'package:pollo/features/auth/presentation/views/widgets/sign_up/social_media_row.dart';

class SignUpBody extends StatelessWidget {
  const SignUpBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SignUpHeader(),
          16.verticalSpace,
          SignUpForm(),
          16.verticalSpace,
          const SocialMediaRow()
        ],
      ),
    );
  }
}

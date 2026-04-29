import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/resources/assets.dart';
import 'package:pollo/features/auth/presentation/views/widgets/sign_up/social_media_icon.dart';

class SocialMediaRow extends StatelessWidget {
  const SocialMediaRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SocialMediaIcon(
          iconImg: AppSvgs.google,
          ontab: () {},
        ),
        16.horizontalSpace,
        SocialMediaIcon(
          iconImg: AppSvgs.facebook,
          ontab: () {},
        ),
      ],
    );
  }
}

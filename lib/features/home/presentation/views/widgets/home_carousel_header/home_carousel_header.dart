import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_carousel_header/home_carousel_background.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_carousel_header/home_carousel_builder.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_carousel_header/home_carousel_indicator.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_carousel_header/home_carousel_item.dart';

class HomeCarouselHeader extends StatelessWidget {
  const HomeCarouselHeader({super.key});
  final List<Widget> appCarouselList = const [
    HomeCarouselItem(),
    HomeCarouselItem(),
    HomeCarouselItem(),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: AlignmentGeometry.center,
          children: [
            const HomeCarouselBackground(),
            HomeCarouselBuilder(
              carouselList: appCarouselList,
            ),
            Positioned(
              bottom: 20.h,
              child: HomeCarouselIndicator(
                lenght: appCarouselList.length,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

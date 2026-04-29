import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/helpers/app_functions.dart';
import 'package:pollo/features/home/presentation/manager/Carousel_cubit.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeCarouselIndicator extends StatelessWidget {
  const HomeCarouselIndicator({super.key, required this.lenght});
  final int lenght;
  @override
  Widget build(BuildContext context) {
    final CarouselCubit cubit = context.read<CarouselCubit>();

    return BlocBuilder<CarouselCubit, CarouselState>(
      builder: (context, state) {
        return IgnorePointer(
          child: AnimatedSmoothIndicator(
            activeIndex: cubit.activeIndex,
            count: lenght,
            effect: ExpandingDotsEffect(
              dotWidth: 8.w,
              dotHeight: 6.h,
              spacing: 8.w,
              dotColor: const Color(0xffDBD5C6),
              activeDotColor: Colors.white,
            ),
            textDirection: AppFunctions.isEnglish(context)
                ? TextDirection.ltr
                : TextDirection.rtl,
          ),
        );
      },
    );
  }
}

import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/features/home/data/models/sub_ads/sub_ads_model.dart';
import 'package:pollo/features/home/presentation/manager/Carousel_cubit.dart';

class SubAdsCarouselBuilder extends StatelessWidget {
  const SubAdsCarouselBuilder({
    super.key,
    required this.subAds,
  });

  final List<SubAdsModel> subAds;
  @override
  Widget build(BuildContext context) {
    final CarouselCubit cubit = context.read<CarouselCubit>();
    return CarouselSlider.builder(
      key: ValueKey(context.locale.languageCode),
      itemCount: subAds.length,
      carouselController: cubit.carouselController,
      itemBuilder: (context, index, realIndex) {
        return Container(
          height: 170.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10.r),
            child: Image.network(
              subAds[index].image,
              fit: BoxFit.fill,
            ),
          ),
        );
      },
      options: CarouselOptions(
        height: 170.h,
        autoPlay: false,
        autoPlayInterval: const Duration(seconds: 10),
        enlargeCenterPage: false,
        enableInfiniteScroll: true,
        scrollPhysics: const BouncingScrollPhysics(),
        viewportFraction: 1,
        onPageChanged: (index, reason) {
          cubit.setCurrentPage(index);
        },
      ),
    );
  }
}

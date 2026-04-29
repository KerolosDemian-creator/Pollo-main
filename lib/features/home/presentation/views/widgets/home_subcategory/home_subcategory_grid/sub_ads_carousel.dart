import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/widgets/custom_skeleton_card.dart';
import 'package:pollo/features/home/data/models/sub_ads/sub_ads_model.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_ads/get_sub_ads_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_ads/get_sub_ads_state.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_carousel_header/home_carousel_builder.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_carousel_header/home_carousel_indicator.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_subcategory/home_subcategory_grid/sub_ads_carousel_builder.dart';

class SubAdsCarousel extends StatelessWidget {
  const SubAdsCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetSubAdsCubit, GetSubAdsState>(
      builder: (context, state) {
        return state.when(
          initial: () => _buildLoadingIndicator(),
          loading: () => _buildLoadingIndicator(),
          success: (List<SubAdsModel> subAds) {
            if (subAds.isEmpty) return const SizedBox.shrink();

            return Stack(
              alignment: Alignment.center,
              children: [
                SubAdsCarouselBuilder(subAds: subAds),
                Positioned(
                  bottom: 20.h,
                  child: HomeCarouselIndicator(
                    lenght: subAds.length,
                  ),
                ),
              ],
            );
          },
          error: (String message) => Center(
            child: Text(message),
          ),
        );
      },
    );
  }

  Widget _buildLoadingIndicator() {
    return HomeCarouselBuilder(
      carouselList: [
        CustomSkeletonCard(width: double.infinity, height: 170.h),
      ],
    );
  }
}

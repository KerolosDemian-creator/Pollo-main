import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_subcategory/home_subcategory_grid/home_subcategory_grid.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_subcategory/home_subcategory_grid/sub_ads_carousel.dart';

class HomeSubcategoryBody extends StatelessWidget {
  const HomeSubcategoryBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 16.h)),
        const SliverToBoxAdapter(child: SubAdsCarousel()),
        SliverToBoxAdapter(child: SizedBox(height: 24.h)),
        const SliverToBoxAdapter(child: HomeSubCategoryGrid()),
      ],
    );
  }
}

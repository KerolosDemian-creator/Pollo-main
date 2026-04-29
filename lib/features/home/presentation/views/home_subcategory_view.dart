import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/di/service_locator.dart';
import 'package:pollo/core/widgets/custom_app_bar.dart';
import 'package:pollo/features/home/presentation/manager/Carousel_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_ads/get_sub_ads_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_categories/get_sub_categories_cubit.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_subcategory/home_subcategory_body.dart';

class HomeSubcategoryView extends StatelessWidget {
  const HomeSubcategoryView({super.key, required this.id, required this.title});
  final int id;
  final String title;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<CarouselCubit>(),
        ),
        BlocProvider(
          create: (context) =>
              getIt.get<GetSubCategoriesCubit>()..getSubCategories(id),
        ),
        BlocProvider(
          create: (context) => getIt.get<GetSubAdsCubit>()..getSubAds(id),
        ),
      ],
      child: Scaffold(
        appBar: CustomAppBar(title: title),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: const HomeSubcategoryBody(),
        ),
      ),
    );
  }
}

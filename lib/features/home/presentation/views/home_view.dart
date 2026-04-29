import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/di/service_locator.dart';
import 'package:pollo/features/home/presentation/manager/Carousel_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_ads/get_sub_ads_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_top_level_categories/get_top_level_categories_cubit.dart';
import 'package:pollo/features/home/presentation/views/widgets/home/home_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt.get<CarouselCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<GetTopLevelCategoriesCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<GetSubAdsCubit>(),
        ),
      ],
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: const HomeBody(),
        ),
      ),
    );
  }
}

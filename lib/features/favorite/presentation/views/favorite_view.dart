import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/di/service_locator.dart';
import 'package:pollo/core/helpers/locale_keys.dart';
import 'package:pollo/core/resources/styles.dart';
import 'package:pollo/features/favorite/presentation/manager/delete_fav_product/delete_fav_product_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/fav_cubit/fav_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/get_fav_products/get_fav_products_cubit.dart';
import 'package:pollo/features/favorite/presentation/views/widgets/favorite_list_view.dart';

class FavoriteView extends StatelessWidget {
  const FavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt.get<GetFavProductsCubit>()),
        BlocProvider(
          create: (context) => getIt.get<DeleteFavProductCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt.get<FavCubit>(),
        ),
      ],
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: 8.verticalSpace,
            ),
            SliverToBoxAdapter(
              child: Center(
                child: Text(
                  context.tr(LocaleKeys.favorite),
                  style: TextStyles.style22SemiBold(),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: 8.verticalSpace,
            ),
            const FavoriteListView(),
          ],
        ),
      ),
    );
  }
}

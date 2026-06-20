import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/resources/styles.dart';
import 'package:pollo/core/widgets/custom_skeleton_card.dart';
import 'package:pollo/features/favorite/presentation/manager/get_fav_products/get_fav_products_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/get_fav_products/get_fav_products_state.dart';
import 'package:pollo/features/favorite/presentation/views/widgets/favorite_list_view_item.dart';

class FavoriteListView extends StatelessWidget {
  const FavoriteListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetFavProductsCubit, GetFavProductsState>(
      builder: (context, state) {
        return state.when(
          initial: () => const SliverToBoxAdapter(child: LoadingWidget()),
          loading: () => const SliverToBoxAdapter(child: LoadingWidget()),
          success: (products) {
            return SliverList.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  child: FavoriteListViewItem(
                    product: products[index],
                  ),
                );
              },
            );
          },
          failure: (String error) => SliverToBoxAdapter(
            child: Center(
              child: Text(
                error,
                style: TextStyles.style16Medium(),
              ),
            ),
          ),
        );
      },
    );
  }
}

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 8.h,
      ),
      child: CustomSkeletonCard(
        width: double.infinity,
        height: 155.h,
      ),
    );
  }
}

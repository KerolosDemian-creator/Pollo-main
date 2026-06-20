import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/helpers/extensions.dart';
import 'package:pollo/core/routing/routes.dart';
import 'package:pollo/core/widgets/custom_skeleton_card.dart';
import 'package:pollo/features/favorite/presentation/manager/delete_fav_product/delete_fav_product_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/delete_fav_product/delete_fav_product_state.dart';
import 'package:pollo/features/favorite/presentation/manager/fav_cubit/fav_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/fav_cubit/fav_state.dart';
import 'package:pollo/features/favorite/presentation/manager/get_fav_products/get_fav_products_cubit.dart';
import 'package:pollo/features/products/data/models/product_model/product_model.dart';
import 'package:pollo/features/products/presentation/manager/product_cubit/product_cubit.dart';
import 'package:pollo/features/products/presentation/manager/product_cubit/product_state.dart';
import 'package:pollo/features/products/presentation/views/widgets/products/products_list_view_item.dart';

class ProductsListView extends StatelessWidget {
  const ProductsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<FavCubit, FavState>(
          listener: (context, state) {
            state.maybeWhen(
              success: () {
                context.read<GetFavProductsCubit>().getFavProducts();
              },
              orElse: () {},
            );
          },
        ),
        BlocListener<DeleteFavProductCubit, DeleteFavProductState>(
          listener: (context, state) {
            state.maybeWhen(
              success: () {
                context.read<GetFavProductsCubit>().getFavProducts();
              },
              orElse: () {},
            );
          },
        ),
      ],
      child: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          return state.when(
            initial: () => _loading(),
            loading: () => _loading(),
            success: (List<ProductModel> products) =>
                _buildList(context, products),
            failure: (error) => SliverToBoxAdapter(
              child: Center(child: Text(error)),
            ),
          );
        },
      ),
    );
  }

  SliverList _buildList(BuildContext context, List<ProductModel> products) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final product = products[index];
          final heroTag = 'product_hero_$index';

          return Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: GestureDetector(
              onTap: () {
                context.pushNamed(
                  Routes.productsDetails,
                  arguments: heroTag,
                );
              },
              child: ProductsListViewItem(
                // مررنا الـ Key هنا لضمان تدمير وإعادة بناء الـ Item فوراً بالبيانات الجديدة
                key: ValueKey('product_${product.id}'),
                product: product,
              ),
            ),
          );
        },
        childCount: products.length,
      ),
    );
  }

  SliverList _loading() {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: CustomSkeletonCard(
              width: double.infinity,
              height: 155.h,
            ),
          );
        },
        childCount: 6,
      ),
    );
  }
}

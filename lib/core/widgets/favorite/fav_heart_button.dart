import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pollo/core/resources/assets.dart';
import 'package:pollo/core/resources/colors.dart';
import 'package:pollo/features/favorite/presentation/manager/delete_fav_product/delete_fav_product_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/fav_cubit/fav_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/get_fav_products/get_fav_products_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/get_fav_products/get_fav_products_state.dart';
import 'package:pollo/features/products/data/models/product_model/product_model.dart';

class FavHeartButton extends StatelessWidget {
  const FavHeartButton({super.key, required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final isFav = context.select<GetFavProductsCubit, bool>(
      (cubit) => cubit.state.maybeWhen(
        success: (favorites) =>
            favorites.any((fav) => fav.product.id == product.id),
        orElse: () => false,
      ),
    );
    return InkWell(
      onTap: () {
        if (isFav) {
          context
              .read<DeleteFavProductCubit>()
              .deletefavProduct(product.id)
              .then((_) {
            context.read<GetFavProductsCubit>().getFavProducts();
          });
        } else {
          context.read<FavCubit>().addToFav(product.id).then((_) {
            context.read<GetFavProductsCubit>().getFavProducts();
          });
        }
      },
      child: SvgPicture.asset(
        isFav ? AppSvgs.heartFill : AppSvgs.heartOutlined,
        width: 24.r,
        height: 24.r,
        colorFilter: ColorFilter.mode(
          isFav ? Colors.red : AppColors.secondaryText,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}

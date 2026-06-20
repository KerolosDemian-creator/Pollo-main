import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/helpers/app_functions.dart';
import 'package:pollo/core/helpers/locale_keys.dart';
import 'package:pollo/core/resources/colors.dart';
import 'package:pollo/core/resources/styles.dart';
import 'package:pollo/core/widgets/favorite/fav_heart_button.dart';
import 'package:pollo/core/widgets/star_rating.dart';
import 'package:pollo/features/favorite/data/models/wishlist_model/wishlist_model.dart';

class FavoriteListViewItem extends StatelessWidget {
  const FavoriteListViewItem({required this.product, super.key});

  final WishlistModel product;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 155.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.horizontal(
              left:
                  AppFunctions.isEnglish(context) ? Radius.circular(8.r) : null,
              right:
                  AppFunctions.isEnglish(context) ? null : Radius.circular(8.r),
            ),
            child: Image.network(
              product.product.image,
              height: 155.h,
              width: 130.w,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          product.product.name,
                          style: TextStyles.style16Medium(),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      FavHeartButton(product: product.product),
                    ],
                  ),
                  Text(
                    '${context.tr(LocaleKeys.price)} ${product.product.price}',
                    style: TextStyles.style16Medium(),
                  ),
                  StarRating(
                    rating: product.product.reviewsAvgRating?.toDouble() ?? 0.0,
                    ignoreGestures: true,
                    onRatingUpdate: (value) {},
                  ),
                  Text(
                    '${product.product.country.name} - ${product.product.city.name}',
                    style: TextStyles.style14Medium(
                        color: AppColors.secondaryText),
                  ),
                  Text(
                    context.tr(
                      LocaleKeys.daysAgo.plural(2),
                    ),
                    style: TextStyles.style14Medium(
                        color: AppColors.secondaryText),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

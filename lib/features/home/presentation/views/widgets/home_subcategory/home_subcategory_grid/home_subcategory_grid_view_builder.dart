import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/helpers/extensions.dart';
import 'package:pollo/core/helpers/locale_keys.dart';
import 'package:pollo/core/routing/routes.dart';
import 'package:pollo/core/widgets/custom_skeleton_card.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_categories/get_sub_categories_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_categories/get_sub_categories_state.dart';
import 'package:pollo/features/home/presentation/views/widgets/home_subcategory/home_subcategory_grid/home_category_grid_view_item.dart';

class HomeSubcategoryGridViewBuilder extends StatelessWidget {
  const HomeSubcategoryGridViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetSubCategoriesCubit, GetSubCategoriesState>(
      builder: (context, state) {
        return state.when(
          initial: () => const SizedBox(),
          loading: () {
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: 16.h),
              itemCount: 6,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16.h,
                crossAxisSpacing: 16.w,
                childAspectRatio: 164 / 190,
              ),
              itemBuilder: (context, index) {
                return CustomSkeletonCard(
                  width: 165.w,
                  height: 190.h,
                );
              },
            );
          },
          error: (message) => Center(child: Text(message)),
          loaded: (subCategories) {
            if (subCategories.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    LocaleKeys.noItems.tr(),
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              );
            }

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: 16.h),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16.h,
                crossAxisSpacing: 16.w,
                childAspectRatio: 164 / 190,
              ),
              itemCount: subCategories.length,
              itemBuilder: (context, index) {
                final item = subCategories[index];

                return GestureDetector(
                  onTap: () {
                    context.pushNamed(Routes.products,
                        arguments: {'title': item.name, 'id': item.id});
                  },
                  child: HomeSubcategoryGridViewItem(
                    image: item.image,
                    subCategoryName: item.name,
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

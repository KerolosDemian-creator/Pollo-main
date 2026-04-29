import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/helpers/extensions.dart';
import 'package:pollo/core/routing/routes.dart';
import 'package:pollo/core/widgets/custom_skeleton_card.dart';
import 'package:pollo/features/home/presentation/manager/get_top_level_categories/get_top_level_categories_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_top_level_categories/get_top_level_categories_state.dart';
import 'package:pollo/features/home/presentation/views/widgets/home/home_grid/home_grid_view_item.dart';

class HomeGridViewBuilder extends StatelessWidget {
  const HomeGridViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetTopLevelCategoriesCubit, GetTopLevelCategoriesState>(
      builder: (context, state) {
        return state.when(
          initial: () => _loadingGrid(),
          loading: () => _loadingGrid(),
          success: (categories) {
            return GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 16.h,
                crossAxisSpacing: 16.w,
                childAspectRatio: 104 / 105,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];

                return GestureDetector(
                  onTap: () {
                    context.pushNamed(
                      Routes.homeSubcategory,
                      arguments: {
                        'id': category.id,
                        'title': category.name,
                      },
                    );
                  },
                  child: HomeGridViewItem(
                    categoryName: category.name,
                    image: category.image,
                  ),
                );
              },
            );
          },
          error: (message) => Padding(
            padding: const EdgeInsets.all(16),
            child: Center(child: Text(message)),
          ),
        );
      },
    );
  }

  Widget _loadingGrid() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(vertical: 16.h),
      itemCount: 6,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 16.h,
        crossAxisSpacing: 16.w,
        childAspectRatio: 104 / 95,
      ),
      itemBuilder: (context, index) {
        return CustomSkeletonCard(
          width: 104.w,
          height: 95.h,
        );
      },
    );
  }
}

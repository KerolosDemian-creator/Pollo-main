import 'package:pollo/core/networking/api_failure.dart';
import 'package:dartz/dartz.dart';
import 'package:pollo/features/home/data/models/category_model/category_model.dart';
import 'package:pollo/features/home/data/models/sub_ads/sub_ads_model.dart';
import 'package:pollo/features/home/data/models/sub_category/sub_category_model.dart';
import 'package:pollo/features/home/data/models/top_level_categories_model/top_level_categories_model.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<CategoryModel>>> getAllCategories();
  Future<Either<Failure, List<TopLevelCategoriesModel>>>
      getTopLevelCategories();

  Future<Either<Failure, List<SubCategoryModel>>> getSubCategories(int id);
  Future<Either<Failure, List<SubAdsModel>>> getSubAds(int id);
}

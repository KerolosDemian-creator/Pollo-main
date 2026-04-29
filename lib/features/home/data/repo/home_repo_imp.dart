import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:pollo/core/networking/api_endpoints.dart';
import 'package:pollo/core/networking/api_failure.dart';
import 'package:pollo/core/networking/api_services.dart';
import 'package:pollo/features/home/data/models/category_model/category_model.dart';
import 'package:pollo/features/home/data/models/sub_ads/sub_ads_model.dart';
import 'package:pollo/features/home/data/models/sub_category/sub_category_model.dart';
import 'package:pollo/features/home/data/models/top_level_categories_model/top_level_categories_model.dart';
import 'package:pollo/features/home/data/repo/home_repo.dart';

class HomeRepoImp implements HomeRepo {
  final ApiService apiService;
  HomeRepoImp({required this.apiService});

  @override
  Future<Either<Failure, List<CategoryModel>>> getAllCategories() async {
    try {
      final response = await apiService.get(endpoint: ApiEndpoints.categories);
      print(response);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final List<CategoryModel> categories = (response.data['data'] as List)
            .map((category) => CategoryModel.fromJson(category))
            .toList();
        return right(categories);
      } else {
        return left(ServerFailure.fromResponse(
          statusCode: response.statusCode ?? 500,
          data: response.data,
        ));
      }
    } on DioException catch (e) {
      return left(ServerFailure.fromDioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SubCategoryModel>>> getSubCategories(
      int id) async {
    try {
      final response =
          await apiService.get(endpoint: ApiEndpoints.subCategory(id));

      if (response.statusCode == 200 || response.statusCode == 201) {
        final List<SubCategoryModel> subCategories =
            (response.data['data'] as List)
                .map((category) => SubCategoryModel.fromJson(category))
                .toList();
        return right(subCategories);
      } else {
        return left(ServerFailure.fromResponse(
          statusCode: response.statusCode ?? 500,
          data: response.data,
        ));
      }
    } on DioException catch (e) {
      return left(ServerFailure.fromDioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TopLevelCategoriesModel>>>
      getTopLevelCategories() async {
    try {
      final response =
          await apiService.get(endpoint: ApiEndpoints.topLevelCategory);
      print(response);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final List<TopLevelCategoriesModel> categories =
            (response.data['data'] as List)
                .map((category) => TopLevelCategoriesModel.fromJson(category))
                .toList();
        return right(categories);
      } else {
        return left(ServerFailure.fromResponse(
          statusCode: response.statusCode ?? 500,
          data: response.data,
        ));
      }
    } on DioException catch (e) {
      return left(ServerFailure.fromDioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SubAdsModel>>> getSubAds(int id) async {
    try {
      final response = await apiService.get(endpoint: ApiEndpoints.subAds(id));
      final List<SubAdsModel> subAds = [];
      for (var subAd in response.data['data']) {
        subAds.add(SubAdsModel.fromJson(subAd));
      }
      return right(subAds);
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}

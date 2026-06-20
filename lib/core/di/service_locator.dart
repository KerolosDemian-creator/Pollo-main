import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pollo/core/helpers/cubits/app_cubit/app_cubit.dart';
import 'package:pollo/core/networking/api_services.dart';
import 'package:pollo/core/networking/dio_factory.dart';
import 'package:pollo/features/auth/data/repo/auth_repo_impl.dart';
import 'package:pollo/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/login_cubit/login_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/send_otp_cubit/send_otp_cubit.dart';
import 'package:pollo/features/auth/presentation/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:pollo/features/bottom_nav/presentation/manager/bottom_nav_cubit.dart';
import 'package:pollo/features/drawer_pages/presentation/manager/drawer_pages_cubit.dart';
import 'package:pollo/features/favorite/data/repo/fav_repo_imp.dart';
import 'package:pollo/features/favorite/presentation/manager/delete_fav_product/delete_fav_product_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/fav_cubit/fav_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/get_fav_products/get_fav_products_cubit.dart';
import 'package:pollo/features/home/data/repo/home_repo_imp.dart';
import 'package:pollo/features/home/presentation/manager/Carousel_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_ads/get_sub_ads_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_categories/get_sub_categories_cubit.dart';
import 'package:pollo/features/home/presentation/manager/get_top_level_categories/get_top_level_categories_cubit.dart';
import 'package:pollo/features/home/presentation/manager/home/home_cubit.dart';
import 'package:pollo/features/products/data/repos/product_repo_imp.dart';
import 'package:pollo/features/products/presentation/manager/product_cubit/product_cubit.dart';
import 'package:pollo/features/products/presentation/manager/product_ui_states/products_cubit.dart';
import 'package:pollo/features/splash_onboarding/presentation/manager/onboarding_cubit.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Register Dio instance
  getIt.registerSingleton<Dio>(DioFactory.dio);
  // Register API Service with the Dio instance
  getIt.registerSingleton<ApiService>(ApiService(getIt.get<Dio>()));
  // Register application-wide cubits
  getIt.registerFactory<AppCubit>(() => AppCubit());
  getIt.registerFactory<SignUpCubit>(() =>
      SignUpCubit(authRepo: AuthRepoImpl(apiService: getIt.get<ApiService>())));
  getIt.registerFactory<LoginCubit>(() =>
      LoginCubit(authRepo: AuthRepoImpl(apiService: getIt.get<ApiService>())));

  // <---------------------------------------------------------------------------->
  // Features
  // <---------------------------------------------------------------------------->
  // Onboarding
  getIt.registerFactory<OnboardingCubit>(() => OnboardingCubit());
  // <---------------------------------------------------------------------------->
  // Auth
  getIt.registerLazySingleton(
    () => AuthRepoImpl(apiService: getIt.get<ApiService>()),
  );
  getIt.registerFactory<AuthCubit>(() => AuthCubit());
  // <---------------------------------------------------------------------------->
  // Bottom Nav
  getIt.registerFactory<BottomNavCubit>(() => BottomNavCubit());
  // <---------------------------------------------------------------------------->
  // Home
  getIt.registerFactory<CarouselCubit>(() => CarouselCubit());
  getIt.registerFactory<HomeCubit>(() => HomeCubit(
          homeRepo: HomeRepoImp(
        apiService: getIt.get<ApiService>(),
      )));
  getIt.registerFactory<GetTopLevelCategoriesCubit>(
      () => GetTopLevelCategoriesCubit(
              homeRepo: HomeRepoImp(
            apiService: getIt.get<ApiService>(),
          ))
            ..getTopLevelCategories());
  getIt.registerFactory<GetSubCategoriesCubit>(
    () => GetSubCategoriesCubit(
      homeRepo: HomeRepoImp(
        apiService: getIt.get<ApiService>(),
      ),
    ),
  );
  getIt.registerFactory<GetSubAdsCubit>(
    () => GetSubAdsCubit(
      homeRepo: HomeRepoImp(
        apiService: getIt.get<ApiService>(),
      ),
    ),
  );
  getIt.registerFactory<SendOtpCubit>(
    () => SendOtpCubit(
      authRepo: AuthRepoImpl(apiService: getIt.get<ApiService>()),
    ),
  );
  getIt.registerFactory<ProductCubit>(
    () => ProductCubit(
      productRepo: ProductRepoImp(
        apiService: getIt<ApiService>(),
      ),
    ),
  );

  // <---------------------------------------------------------------------------->
  // Products
  getIt.registerFactory<ProductsCubit>(() => ProductsCubit());
  // <---------------------------------------------------------------------------->
  // Drawer Pages
  getIt.registerFactory<DrawerPagesCubit>(() => DrawerPagesCubit());

  // <---------------------------------------------------------------------------->
  // Favorite Products
  getIt.registerFactory<FavCubit>(
    () => FavCubit(
      favRepo: FavRepoImp(
        apiService: getIt.get<ApiService>(),
      ),
    ),
  );
  getIt.registerLazySingleton<GetFavProductsCubit>(
    () => GetFavProductsCubit(
      favRepo: FavRepoImp(apiService: getIt.get<ApiService>()),
    ),
  );
  getIt.registerFactory<DeleteFavProductCubit>(
    () => DeleteFavProductCubit(
      favRepo: FavRepoImp(
        apiService: getIt.get<ApiService>(),
      ),
    ),
  );
}

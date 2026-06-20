import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pollo/core/di/service_locator.dart';
import 'package:pollo/core/widgets/custom_app_bar.dart';
import 'package:pollo/features/favorite/presentation/manager/delete_fav_product/delete_fav_product_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/fav_cubit/fav_cubit.dart';
import 'package:pollo/features/favorite/presentation/manager/get_fav_products/get_fav_products_cubit.dart';
import 'package:pollo/features/products/presentation/manager/product_cubit/product_cubit.dart';
import 'package:pollo/features/products/presentation/manager/product_ui_states/products_cubit.dart';
import 'package:pollo/features/products/presentation/views/widgets/products/products_body.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final String title = arguments['title'] as String;
    final int id = arguments['id'] as int;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt.get<ProductsCubit>(),
        ),
        BlocProvider(
          create: (_) => getIt.get<ProductCubit>()..getProducts(id),
        ),
        BlocProvider(
          create: (_) => getIt.get<FavCubit>(),
        ),
        BlocProvider.value(value: getIt.get<GetFavProductsCubit>()),
        BlocProvider(
          create: (_) => getIt.get<DeleteFavProductCubit>(),
        ),
      ],
      child: Scaffold(
        appBar: CustomAppBar(title: title),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: const ProductsBody(),
        ),
      ),
    );
  }
}

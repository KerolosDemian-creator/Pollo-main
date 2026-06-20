import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/features/favorite/data/repo/fav_repo.dart';
import 'package:pollo/features/favorite/presentation/manager/get_fav_products/get_fav_products_state.dart';

class GetFavProductsCubit extends Cubit<GetFavProductsState> {
  final FavRepo favRepo;
  GetFavProductsCubit({required this.favRepo})
      : super(const GetFavProductsState.initial());

  Future<void> getFavProducts({bool isRefresh = false}) async {
    if (!isRefresh) {
      emit(const GetFavProductsState.loading());
    }

    final result = await favRepo.getFavProducts();

    result.fold(
      (error) => emit(GetFavProductsState.failure(error: error.message)),
      (success) {
        emit(GetFavProductsState.success(products: List.from(success)));
      },
    );
  }
}

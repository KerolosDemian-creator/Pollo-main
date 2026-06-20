import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/features/favorite/data/repo/fav_repo.dart';
import 'package:pollo/features/favorite/presentation/manager/delete_fav_product/delete_fav_product_state.dart';

class DeleteFavProductCubit extends Cubit<DeleteFavProductState> {
  DeleteFavProductCubit({required this.favRepo})
      : super(const DeleteFavProductState.initial());
  final FavRepo favRepo;
  Future<void> deletefavProduct(int id) async {
    emit(const DeleteFavProductState.loading());
    final result = await favRepo.removeFromFav(id);
    result.fold(
        (error) => emit(DeleteFavProductState.failure(error: error.message)),
        (success) => emit(const DeleteFavProductState.success()));
  }
}

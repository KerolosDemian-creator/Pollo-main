import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/features/favorite/data/repo/fav_repo.dart';
import 'package:pollo/features/favorite/presentation/manager/fav_cubit/fav_state.dart';

class FavCubit extends Cubit<FavState> {
  final FavRepo favRepo;
  FavCubit({required this.favRepo}) : super(const FavState.initial());

  Future<void> addToFav(int productId) async {
    emit(const FavState.loading());
    final result = await favRepo.addToFav(productId);
    result.fold((error) => emit(FavState.failure(error: error.message)),
        (success) => emit(const FavState.success()));
  }
}

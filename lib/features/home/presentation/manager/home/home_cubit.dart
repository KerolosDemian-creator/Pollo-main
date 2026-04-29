import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/features/home/data/repo/home_repo.dart';
import 'package:pollo/features/home/presentation/manager/home/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo homeRepo;
  HomeCubit({required this.homeRepo}) : super(HomeInitialState());

  Future<void> getAllCategories() async {
    emit(HomeLoadingState());
    final result = await homeRepo.getAllCategories();
    result.fold((error) => emit(HomeFailureState(errMessage: error.message)),
        (categories) => emit(HomeSuccessState(categories: categories)));
  }
}

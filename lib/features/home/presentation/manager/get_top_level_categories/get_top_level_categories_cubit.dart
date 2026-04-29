import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/features/home/data/repo/home_repo.dart';
import 'package:pollo/features/home/presentation/manager/get_top_level_categories/get_top_level_categories_state.dart';

class GetTopLevelCategoriesCubit extends Cubit<GetTopLevelCategoriesState> {
  final HomeRepo homeRepo;
  GetTopLevelCategoriesCubit({required this.homeRepo})
      : super(const GetTopLevelCategoriesState.initial());
  Future<void> getTopLevelCategories() async {
    emit(const GetTopLevelCategoriesState.loading());
    final result = await homeRepo.getTopLevelCategories();
    result.fold(
        (error) => emit(GetTopLevelCategoriesState.error(error.message)),
        (categories) => emit(GetTopLevelCategoriesState.success(categories)));
  }
}

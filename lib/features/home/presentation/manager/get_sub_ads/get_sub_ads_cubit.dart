import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/features/home/data/repo/home_repo.dart';
import 'package:pollo/features/home/presentation/manager/get_sub_ads/get_sub_ads_state.dart';

class GetSubAdsCubit extends Cubit<GetSubAdsState> {
  final HomeRepo homeRepo;
  GetSubAdsCubit({required this.homeRepo})
      : super(const GetSubAdsState.initial());

  Future<void> getSubAds(int id) async {
    emit(const GetSubAdsState.loading());
    final result = await homeRepo.getSubAds(id);
    result.fold((error) => emit(GetSubAdsState.error(error.message)),
        (subAds) => emit(GetSubAdsState.success(subAds)));
  }
}

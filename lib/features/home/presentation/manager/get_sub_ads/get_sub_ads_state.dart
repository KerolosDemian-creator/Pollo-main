import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/home/data/models/sub_ads/sub_ads_model.dart';

part 'get_sub_ads_state.freezed.dart';

@freezed
class GetSubAdsState with _$GetSubAdsState {
  const factory GetSubAdsState.initial() = _Initial;

  const factory GetSubAdsState.loading() = _Loading;

  const factory GetSubAdsState.success(
    List<SubAdsModel> subAds,
  ) = _Success;

  const factory GetSubAdsState.error(
    String message,
  ) = _Error;
}

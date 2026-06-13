import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pollo/features/products/data/models/product_model/product_model.dart';

part 'product_state.freezed.dart';

@freezed
class ProductState with _$ProductState {
  const factory ProductState.initial() = ProductInitial;

  const factory ProductState.loading() = ProductLoading;

  const factory ProductState.success({
    required List<ProductModel> products,
  }) = ProductSuccess;

  const factory ProductState.failure({
    required String error,
  }) = ProductFailure;
}

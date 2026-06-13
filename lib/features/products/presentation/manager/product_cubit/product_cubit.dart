import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pollo/features/products/data/repos/product_repo.dart';
import 'package:pollo/features/products/presentation/manager/product_cubit/product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit({required this.productRepo})
      : super(const ProductState.initial());
  final ProductRepo productRepo;
  Future<void> getProducts(int id) async {
    emit(const ProductState.loading());
    final data = await productRepo.getProducts(id);
    data.fold((error) => emit(ProductState.failure(error: error.message)),
        (products) => emit(ProductState.success(products: products)));
  }
}

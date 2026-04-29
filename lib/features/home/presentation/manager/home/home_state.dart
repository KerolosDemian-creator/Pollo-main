import 'package:pollo/features/home/data/models/category_model/category_model.dart';

abstract class HomeState {}

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeSuccessState extends HomeState {
  final List<CategoryModel> categories;

  HomeSuccessState({required this.categories});
}

class HomeFailureState extends HomeState {
  final String errMessage;

  HomeFailureState({required this.errMessage});
}

import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'Carousel_state.dart';

class CarouselCubit extends Cubit<CarouselState> {
  CarouselCubit() : super(CarouselInitial());
  final CarouselSliderController carouselController =
      CarouselSliderController();

  int activeIndex = 0;

  void setCurrentPage(int index) {
    activeIndex = index;
    emit(CarouselIndexChanged());
  }
}

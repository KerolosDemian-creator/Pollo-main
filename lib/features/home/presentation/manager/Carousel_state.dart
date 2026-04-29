part of 'Carousel_cubit.dart';

@immutable
sealed class CarouselState {}

final class CarouselInitial extends CarouselState {}

final class CarouselIndexChanged extends CarouselState {}

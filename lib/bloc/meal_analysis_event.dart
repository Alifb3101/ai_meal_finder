import 'package:equatable/equatable.dart';

abstract class MealAnalysisEvent extends Equatable {
  const MealAnalysisEvent();


  @override
  List<Object?> get props => [];
}


class AnalyzeMealEvent extends MealAnalysisEvent {
  final String  mealImage;


  const AnalyzeMealEvent(this.mealImage);


  @override
  List<Object?> get props => [mealImage];
}


class ClearMealAnalysisEvent extends MealAnalysisEvent {}
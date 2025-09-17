import 'package:equatable/equatable.dart';
import '../features/meal_analysis/domain/entities/meal_analysis_entity.dart';

abstract class MealAnalysisState extends Equatable {
  const MealAnalysisState();

  @override
  List<Object?> get props => [];
}

class MealAnalysisInitial extends MealAnalysisState {}

class MealAnalysisLoading extends MealAnalysisState {}

class MealAnalysisSuccess extends MealAnalysisState {
  final MealAnalysisEntity meal;

  const MealAnalysisSuccess(this.meal);

  @override
  List<Object?> get props => [meal];
}


class MealAnalysisFailure extends MealAnalysisState {
  final String message;
  const MealAnalysisFailure(this.message);
}
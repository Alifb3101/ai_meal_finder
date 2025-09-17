

import '../../domain/entities/meal_analysis_entity.dart';

abstract class MealRepository {
  Future<MealAnalysisEntity> analyzeMealFromImage(String imageFile);
}

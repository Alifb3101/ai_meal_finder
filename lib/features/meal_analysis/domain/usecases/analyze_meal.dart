import '../../data/repositories/meal_repository.dart';
import '../entities/meal_analysis_entity.dart';

class AnalyzeMeal {
  final MealRepository repository;

  AnalyzeMeal(this.repository);

  Future<MealAnalysisEntity> call(String imageFile) {
    return repository.analyzeMealFromImage(imageFile);
  }
}

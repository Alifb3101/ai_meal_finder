
import '../../domain/entities/meal_analysis_entity.dart';
import '../datasources/gemini_remote_data_source.dart';
import '../models/meal_model.dart';
import 'meal_repository.dart';

class MealRepositoryImpl implements MealRepository {
  final GeminiRemoteDataSource remoteDataSource;

  MealRepositoryImpl({required this.remoteDataSource});

  @override
  Future<MealAnalysisEntity> analyzeMealFromImage(String base64Image) async {
    final raw = await remoteDataSource.analyzeImage(base64Image);
    print("Gemini Raw Response ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++: $raw");
    final parsed = raw;
    final model = MealModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: parsed['meal_name'] ?? 'Unknown Meal',
      ingredients: List<String>.from(parsed['ingredients'] ?? []),
      nutrients: Map<String, dynamic>.from(parsed['nutrients'] ?? {}),
      description: '',
      capturedAt: DateTime.now(),
    );


    return model.toEntity();
  }

}

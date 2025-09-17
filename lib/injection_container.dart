import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'bloc/meal_analysis_bloc.dart';
import 'features/meal_analysis/data/datasources/gemini_remote_data_source.dart';
import 'features/meal_analysis/data/repositories/meal_repository_impl.dart';
import 'features/meal_analysis/domain/usecases/analyze_meal.dart';

final sl = <String, dynamic>{};

Future<void> init() async {
  // Dio client
  final dio = Dio(
    BaseOptions(baseUrl: "https://gemini.googleapis.com/"),
  );

  final apiKey = dotenv.env['GEMINI_API_KEY']!;
  // DataSource
  sl['remoteDataSource'] = GeminiRemoteDataSourceImpl(dio: dio, apiKey: apiKey);

  // Repository
  sl['mealRepository'] = MealRepositoryImpl(
    remoteDataSource: sl['remoteDataSource'],
  );

  // UseCase
  sl['analyzeMeal'] = AnalyzeMeal(sl['mealRepository']);

  // Bloc
  sl['mealAnalysisBloc'] = MealAnalysisBloc(sl['analyzeMeal']);
}

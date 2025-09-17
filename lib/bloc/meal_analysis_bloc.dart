import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../features/meal_analysis/domain/usecases/analyze_meal.dart';
import 'meal_analysis_event.dart';
import 'meal_analysis_state.dart';

class MealAnalysisBloc extends Bloc<MealAnalysisEvent, MealAnalysisState> {
  final AnalyzeMeal analyzeMeal;

  MealAnalysisBloc(this.analyzeMeal) : super(MealAnalysisInitial()) {
    on<AnalyzeMealEvent>((event, emit) async {
      emit(MealAnalysisLoading());
      try {

        final analysis = await analyzeMeal(event.mealImage);
        emit(MealAnalysisSuccess(analysis));
      } on DioException catch (dioError) {
        emit(MealAnalysisFailure(
          "Network error: ${dioError.response?.statusCode} - ${dioError.response?.statusMessage}\n"
              "Details: ${dioError.response?.data ?? dioError.message}",
        ));
      } on FormatException catch (formatError) {
        emit(MealAnalysisFailure("Data format error: ${formatError.message}"));
      } catch (e) {
        emit(MealAnalysisFailure("Unexpected error: ${e.toString()}"));
      }
    });

    on<ClearMealAnalysisEvent>((event, emit) {
      emit(MealAnalysisInitial());
    });
  }
}

import 'package:equatable/equatable.dart';

class MealAnalysisEntity extends Equatable {
  final String id;
  final String name;
  final String description;
  final Map<String, dynamic> nutrients;
  final List<String> ingredients;
  final DateTime capturedAt;

  const MealAnalysisEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.nutrients,
    required this.ingredients,
    required this.capturedAt,
  });

  @override
  List<Object?> get props => [name, ingredients, id, description,nutrients, capturedAt];
}


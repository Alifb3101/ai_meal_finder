import '../../domain/entities/meal_analysis_entity.dart';


class MealModel {
  final String id;
  final String name;
  final String description;
  final Map<String, dynamic> nutrients;
  final List<String> ingredients;
  final DateTime capturedAt;


  MealModel({
    required this.id,
    required this.name,
    required this.description,
    required this.nutrients,
    required this.ingredients,
    required this.capturedAt,
  });


  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: json['name'] ?? 'Unknown',
      description: json['description'] ?? '',
      nutrients: Map<String, double>.from((json['nutrients'] ?? {}).map((k, v) => MapEntry(k, (v as num).toDouble()))),
      ingredients: List<String>.from(json['ingredients'] ?? []),
      capturedAt: DateTime.parse(json['capturedAt'] ?? DateTime.now().toIso8601String()),
    );
  }


  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'nutrients': nutrients,
    'ingredients': ingredients,
    'capturedAt': capturedAt.toIso8601String(),
  };


  MealAnalysisEntity toEntity() => MealAnalysisEntity(
    id: id,
    name: name,
    description: description,
    nutrients: nutrients,
    ingredients: ingredients,
    capturedAt: capturedAt,

  );
}
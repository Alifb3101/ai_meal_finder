import 'dart:convert';

import 'package:dio/dio.dart';

abstract class GeminiRemoteDataSource {
  Future<Map<String, dynamic>> analyzeImage(String base64Image);
}

class GeminiRemoteDataSourceImpl implements GeminiRemoteDataSource {
  final Dio dio;
  final String apiKey;

  GeminiRemoteDataSourceImpl({required this.dio, required this.apiKey});

  @override
  Future<Map<String, dynamic>> analyzeImage(String base64Image) async {
    try {
      final response = await dio.post(
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$apiKey",
        options: Options(headers: {"Content-Type": "application/json"}),
        data: {
          "contents": [
            {
              "parts": [
                {
                  "text":
                  "Analyze this meal image and return ONLY a valid JSON object with keys: "
                      "'meal_name', 'ingredients' (list of strings), 'nutrients' (calories, protein, carbs, fats). "
                      "Do not include any extra text. If unknown, fill with default values."
                },
                {
                  "inline_data": {
                    "mime_type": "image/jpeg",
                    "data": base64Image,
                  }
                }
              ]
            }
          ]
        },
      );
      print("Full Gemini Response{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{: ${response.data}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}");
      // Correct path to raw text
      String rawText = response.data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? '{}';

      // Remove backticks and whitespace
      rawText = rawText.replaceAll(RegExp(r'```json|```'), '').trim();

      print("RAW Text from Gemini+++++++++++++++++++++++++++++++++++++++++++: $rawText +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");

      // Parse JSON safely
      try {
        final Map<String, dynamic> parsed = jsonDecode(rawText);
        return parsed;
      } catch (e) {
        print("JSON parsing failed: $e");
        return {
          'meal_name': 'Unknown Meal',
          'ingredients': [],
          'nutrients': {'calories': 0, 'protein': 0, 'carbs': 0, 'fats': 0},
        };
      }
    } on DioException catch (e) {
      throw Exception("Gemini API error: ${e.response?.data ?? e.message}");
    }
  }
}


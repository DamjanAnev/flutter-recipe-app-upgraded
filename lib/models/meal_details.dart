import 'meal_summary.dart';

class MealDetails {
  final String id;
  final String name;
  final String thumbnail;
  final String instructions;
  final String category;
  final String area;
  final String youtube;
  final List<String> ingredients;

  MealDetails({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.instructions,
    required this.category,
    required this.area,
    required this.youtube,
    required this.ingredients,
  });

  factory MealDetails.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i']?.toString().trim() ?? '';
      final measure = json['strMeasure$i']?.toString().trim() ?? '';

      if (ingredient.isNotEmpty) {
        ingredients.add(
          measure.isNotEmpty ? '$ingredient - $measure' : ingredient,
        );
      }
    }

    return MealDetails(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      youtube: json['strYoutube'] ?? '',
      ingredients: ingredients,
    );
  }

  MealSummary toSummary() {
    return MealSummary(
      id: id,
      name: name,
      thumbnail: thumbnail,
      category: category,
    );
  }
}

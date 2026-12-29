import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/categories.dart';
import '../models/meal_summary.dart';
import '../models/meal_details.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Categories>> getCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories.php'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List meals = data['categories'] ?? [];

      return meals.map((e) => Categories.fromJson(e)).toList();
    }

    throw Exception('Грешка при преземање категории');
  }

  Future<List<MealSummary>> getMealsByCategory(String category) async {
    final uri = Uri.parse('$baseUrl/filter.php')
        .replace(queryParameters: {'c': category});

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List meals = data['meals'] ?? [];

      return meals.map((e) => MealSummary.fromJson(e)).toList();
    }

    throw Exception('Грешка при преземање рецепти');
  }

  Future<List<MealSummary>> searchMeals(String query) async {
    final uri = Uri.parse('$baseUrl/search.php')
        .replace(queryParameters: {'s': query});

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List meals = data['meals'] ?? [];

      return meals.map((e) => MealSummary.fromJson(e)).toList();
    }

    throw Exception('Грешка при пребарување рецепти');
  }

  Future<MealDetails> getMealDetails(String id) async {
    final uri = Uri.parse('$baseUrl/lookup.php')
        .replace(queryParameters: {'i': id});

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List meals = data['meals'] ?? [];

      if (meals.isEmpty) {
        throw Exception('Рецептот не е пронајден');
      }

      return MealDetails.fromJson(meals.first);
    }

    throw Exception('Грешка при преземање детали');
  }

  Future<MealDetails> getRandomMeal() async {
    final response = await http.get(Uri.parse('$baseUrl/random.php'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List meals = data['meals'] ?? [];

      if (meals.isEmpty) {
        throw Exception('Не е пронајден случаен рецепт');
      }

      return MealDetails.fromJson(meals.first);
    }

    throw Exception('Грешка при преземање случаен рецепт');
  }
}

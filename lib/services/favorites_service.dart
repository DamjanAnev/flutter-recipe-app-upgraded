import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal_summary.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();

  static final FavoritesService instance = FavoritesService._();

  static const String _storageKey = 'favorite_meals';

  List<MealSummary> _favorites = [];

  List<MealSummary> get favorites => _favorites;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();

    final savedMeals = prefs.getStringList(_storageKey) ?? [];

    _favorites = savedMeals.map((meal) {
      return MealSummary.fromJson(jsonDecode(meal));
    }).toList();
  }

  bool isFavorite(String id) {
    return _favorites.any((meal) => meal.id == id);
  }

  Future<void> toggleFavorite(MealSummary meal) async {
    if (isFavorite(meal.id)) {
      _favorites.removeWhere((item) => item.id == meal.id);
    } else {
      _favorites.add(meal);
    }

    await _saveFavorites();
    notifyListeners();
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedMeals = _favorites.map((meal) {
      return jsonEncode(meal.toJson());
    }).toList();

    await prefs.setStringList(_storageKey, savedMeals);
  }
}

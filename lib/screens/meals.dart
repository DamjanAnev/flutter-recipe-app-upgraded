import 'dart:async';

import 'package:flutter/material.dart';

import '../models/meal_summary.dart';
import '../services/api_service.dart';
import '../widgets/meal_card.dart';

class MealsPage extends StatefulWidget {
  final String category;

  const MealsPage({super.key, required this.category});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  List<MealSummary> _meals = [];
  List<MealSummary> _filteredMeals = [];

  bool _isLoading = true;
  String? _error;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    try {
      final meals = await _apiService.getMealsByCategory(widget.category);

      if (!mounted) return;

      setState(() {
        _meals = meals;
        _filteredMeals = meals;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  void _searchMeals(String query) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      if (query.trim().isEmpty) {
        if (!mounted) return;

        setState(() {
          _filteredMeals = _meals;
        });
        return;
      }

      try {
        final results = await _apiService.searchMeals(query);

        if (!mounted) return;

        setState(() {
          _filteredMeals = results.where((meal) {
            return meal.category.toLowerCase() == widget.category.toLowerCase();
          }).toList();
        });
      } catch (e) {
        if (!mounted) return;

        setState(() {
          _filteredMeals = _meals.where((meal) {
            return meal.name.toLowerCase().contains(query.toLowerCase());
          }).toList();
        });
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              onChanged: _searchMeals,
              decoration: InputDecoration(
                hintText: 'Пребарај рецепт...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _searchMeals('');
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                ? Center(child: Text(_error!))
                : _filteredMeals.isEmpty
                ? const Center(child: Text('Нема пронајдени рецепти.'))
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.85,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemCount: _filteredMeals.length,
                    itemBuilder: (context, index) {
                      return MealCard(meal: _filteredMeals[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

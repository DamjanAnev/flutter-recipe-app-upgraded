import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_details.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';

class MealDetailsPage extends StatefulWidget {
  final String mealId;

  const MealDetailsPage({super.key, required this.mealId});

  @override
  State<MealDetailsPage> createState() => _MealDetailsPageState();
}

class _MealDetailsPageState extends State<MealDetailsPage> {
  final ApiService _apiService = ApiService();

  MealDetails? _meal;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    try {
      final meal = await _apiService.getMealDetails(widget.mealId);

      if (!mounted) return;

      setState(() {
        _meal = meal;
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

  Future<void> _openYoutube() async {
    if (_meal == null || _meal!.youtube.isEmpty) return;

    final uri = Uri.parse(_meal!.youtube);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Детали за рецептот')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(child: Text(_error!))
          : _buildContent(),
    );
  }

  Widget _buildContent() {
    final meal = _meal!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              meal.thumbnail,
              width: double.infinity,
              height: 230,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            meal.name,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('Категорија: ${meal.category}'),
          Text('Потекло: ${meal.area}'),
          const SizedBox(height: 12),
          AnimatedBuilder(
            animation: FavoritesService.instance,
            builder: (context, child) {
              final isFavorite = FavoritesService.instance.isFavorite(meal.id);

              return ElevatedButton.icon(
                onPressed: () {
                  FavoritesService.instance.toggleFavorite(meal.toSummary());
                },
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                label: Text(
                  isFavorite ? 'Отстрани од омилени' : 'Додај во омилени',
                ),
              );
            },
          ),
          const Divider(height: 30),
          const Text(
            'Состојки',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...meal.ingredients.map(
            (ingredient) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(ingredient)),
                ],
              ),
            ),
          ),
          const Divider(height: 30),
          const Text(
            'Начин на подготовка',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            meal.instructions,
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 20),
          if (meal.youtube.isNotEmpty)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _openYoutube,
                icon: const Icon(Icons.play_circle_fill),
                label: const Text('Погледни видео на YouTube'),
              ),
            ),
        ],
      ),
    );
  }
}

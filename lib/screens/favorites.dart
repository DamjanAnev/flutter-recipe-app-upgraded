import 'package:flutter/material.dart';

import '../services/favorites_service.dart';
import '../widgets/meal_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Омилени рецепти')),
      body: AnimatedBuilder(
        animation: FavoritesService.instance,
        builder: (context, child) {
          final favorites = FavoritesService.instance.favorites;

          if (favorites.isEmpty) {
            return const Center(
              child: Text(
                'Немаш додадено омилени рецепти.',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              return MealCard(meal: favorites[index]);
            },
          );
        },
      ),
    );
  }
}

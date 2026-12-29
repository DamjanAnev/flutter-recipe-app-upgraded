import 'package:flutter/material.dart';

import '../models/meal_summary.dart';
import '../services/favorites_service.dart';
import '../screens/meal_details.dart';

class MealCard extends StatelessWidget {
  final MealSummary meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealDetailsPage(mealId: meal.id),
                      ),
                    );
                  },
                  child: Image.network(
                    meal.thumbnail,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) {
                      return const Icon(Icons.restaurant, size: 50);
                    },
                  ),
                ),
                Positioned(
                  right: 5,
                  top: 5,
                  child: AnimatedBuilder(
                    animation: FavoritesService.instance,
                    builder: (context, child) {
                      final isFavorite = FavoritesService.instance.isFavorite(
                        meal.id,
                      );

                      return CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            FavoritesService.instance.toggleFavorite(meal);
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              meal.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

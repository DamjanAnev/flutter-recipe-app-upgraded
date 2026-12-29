import 'package:flutter/material.dart';

import '../models/categories.dart';
import '../models/meal_details.dart';
import '../services/api_service.dart';
import '../services/notification_service.dart';
import '../widgets/category_card.dart';
import 'favorites.dart';
import 'meal_details.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  late Future<List<Categories>> _categoriesFuture;

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _categoriesFuture = _apiService.getCategories();
  }

  Future<void> _openRandomMeal() async {
    try {
      final MealDetails meal = await _apiService.getRandomMeal();

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MealDetailsPage(mealId: meal.id),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Грешка: $e')),
      );
    }
  }


        Future<void> _scheduleNotification() async {
    String result;

    try {
      final time = tz.TZDateTime.now(tz.local).add(const Duration(minutes: 2));

      await NotificationService.scheduleDailyNotification(
        hour: time.hour,
        minute: time.minute,
      );

      final pending =
          await FlutterLocalNotificationsPlugin().pendingNotificationRequests();

      result = 'Закажано за ${time.hour}:${time.minute}. Чекаат: ${pending.length}';
    } catch (e) {
      result = 'Грешка: $e';
    }

    debugPrint('NOTIF: $result');

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result)),
    );
  }

  

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Рецепти 🍽️'),
        actions: [
          IconButton(
            tooltip: 'Случаен рецепт',
            icon: const Icon(Icons.shuffle),
            onPressed: _openRandomMeal,
          ),
          IconButton(
            tooltip: 'Дневно известување',
            icon: const Icon(Icons.notifications_active),
            onPressed: _scheduleNotification,
          ),
          IconButton(
            tooltip: 'Омилени рецепти',
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: 'Пребарај категорија...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Categories>>(
              future: _categoriesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Грешка при преземање категории.'),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _categoriesFuture = _apiService.getCategories();
                            });
                          },
                          child: const Text('Обиди се повторно'),
                        ),
                      ],
                    ),
                  );
                }

                final categories = snapshot.data ?? [];

                final filteredCategories = categories.where((category) {
                  return category.category.toLowerCase().contains(_searchQuery);
                }).toList();

                if (filteredCategories.isEmpty) {
                  return const Center(
                    child: Text('Нема пронајдени категории.'),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: filteredCategories.length,
                  itemBuilder: (context, index) {
                    return CategoryCard(category: filteredCategories[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
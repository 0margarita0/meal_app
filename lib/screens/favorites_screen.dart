
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Омилени рецепти')),
      body: fav.favorites.isEmpty
          ? const Center(child: Text('Немате омилени рецепти.'))
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: fav.favorites.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, i) {
                final meal = fav.favorites[i];
                return MealCard(
                  meal: meal,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealDetailScreen(mealId: meal.idMeal),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}

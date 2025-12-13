
import 'package:flutter/material.dart';
import '../models/meal_summary.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<MealSummary> _favorites = [];

  List<MealSummary> get favorites => _favorites;

  bool isFavorite(String idMeal) {
    return _favorites.any((meal) => meal.idMeal == idMeal);
  }

  void toggleFavorite(MealSummary meal) {
    if (isFavorite(meal.idMeal)) {
      _favorites.removeWhere((m) => m.idMeal == meal.idMeal);
    } else {
      _favorites.add(meal);
    }
    notifyListeners();
  }

  void clearFavorites() {
    _favorites.clear();
    notifyListeners();
  }
}

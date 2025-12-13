
import 'package:flutter/material.dart';
import '../services/api_services.dart';
import '../models/category.dart';
import '../widgets/category_card.dart';
import 'category_meals_screen.dart';
import 'meal_detail_screen.dart';
import 'favorites_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService api = ApiService();

  List<Category> categories = [];
  List<Category> filteredCategories = [];

  bool isLoading = true;
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    final data = await api.fetchCategories();
    setState(() {
      categories = data;
      filteredCategories = data;
      isLoading = false;
    });
  }

  void searchCategories(String query) {
    setState(() {
      searchQuery = query;
      filteredCategories = categories.where((cat) {
        return cat.strCategory.toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  Future<void> showRandomMeal() async {
    final meal = await api.fetchRandomMeal();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MealDetailScreen(mealId: meal.idMeal),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text("Meal Categories"),
  actions: [
    // ⭐ FAVORITES
    IconButton(
      icon: const Icon(Icons.star),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const FavoritesScreen(),
          ),
        );
      },
    ),

    // 🔀 RANDOM MEAL
    IconButton(
      icon: const Icon(Icons.shuffle),
      onPressed: showRandomMeal,
    ),
  ],
),

      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: "Search categories...",
                      border: OutlineInputBorder(),
                    ),
                    onChanged: searchCategories,
                  ),
                ),

                // LISTA OD KATEGORII
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: filteredCategories.length,
                    itemBuilder: (context, index) {
                      final category = filteredCategories[index];

                      return CategoryCard(
                        category: category,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CategoryMealsScreen(
                                category: category.strCategory,
                              ),
                            ),
                          );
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


import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_services.dart';
import '../models/meal_detail.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  _MealDetailScreenState createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final ApiService api = ApiService();

  MealDetail? meal;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  Future<void> loadMeal() async {
    final data = await api.fetchMealDetail(widget.mealId);
    setState(() {
      meal = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Meal Details")),

      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // IMAGE
                  Image.network(meal!.strMealThumb),

                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      meal!.strMeal,
                      style:
                          TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                  ),

                  // INSTRUCTIONS
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      meal!.strInstructions,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),

                  // INGREDIENTS TITLE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      "Ingredients",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),

                  // INGREDIENTS LIST
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: meal!.ingredients.entries.map((entry) {
                        return Text("• ${entry.key} — ${entry.value}",
                            style: TextStyle(fontSize: 16));
                      }).toList(),
                    ),
                  ),

                  // YOUTUBE LINK
                  if (meal!.strYoutube != null &&
                      meal!.strYoutube!.trim().isNotEmpty)
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          final url = meal!.strYoutube!;
                          if (await canLaunchUrl(Uri.parse(url))) {
                            launchUrl(Uri.parse(url));
                          }
                        },
                        icon: Icon(Icons.play_circle_fill),
                        label: Text("Watch on YouTube"),
                      ),
                    ),

                  SizedBox(height: 20),
                ],
              ),
            ),
    );
  }
}

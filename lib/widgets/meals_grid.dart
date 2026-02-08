import 'package:flutter/material.dart';
import '../models/food_model.dart';
import 'meal_card.dart';

class MealsGrid extends StatelessWidget {
  const MealsGrid({super.key});

  final List<FoodModel> meals = const [
    FoodModel(
      image: "assets/images/img_1.jpg",
      title: "Special Offer",
      description: "Fresh sandwich made with love",
    ),
    FoodModel(
      image: "assets/images/img_1.jpg",
      title: "Big Mac",
      description: "Juicy beef with special sauce",
    ),
    FoodModel(
      image: "assets/images/img_1.jpg",
      title: "Burger Combo",
      description: "Burger + fries + drink",
    ),
    FoodModel(
      image: "assets/images/img_1.jpg",
      title: "Cheese Burger",
      description: "Extra cheese, extra joy",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
            (context, index) => MealCard(data: meals[index]),
        childCount: meals.length,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 18,
        crossAxisSpacing: 18,
        childAspectRatio: 0.6,
      ),
    );
  }
}

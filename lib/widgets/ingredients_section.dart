import 'package:flutter/material.dart';
import 'custom_ingredient_card.dart';

class IngredientsSection extends StatelessWidget {
  const IngredientsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Ingredients",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            CustomIngredientCard(name: "Beef Patty"),
            CustomIngredientCard(name: "Cheddar"),
            CustomIngredientCard(name: "Lettuce"),
            CustomIngredientCard(name: "Tomato"),
          ],
        ),
      ],
    );
  }
}

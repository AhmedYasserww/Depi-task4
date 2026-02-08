import 'package:flutter/material.dart';

class FoodSearchInput extends StatelessWidget {
  const FoodSearchInput({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        filled: true,
        hintText: "Search meals, burgers...",
        hintStyle: TextStyle(color: Colors.grey.shade600),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFFE53935)),
        fillColor: const Color(0xFFFFEBEE),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

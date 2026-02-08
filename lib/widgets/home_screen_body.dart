import 'package:depi_4/widgets/view_toggle_buttons.dart';
import 'package:flutter/material.dart';

import 'food_search_input.dart';
import 'offer_slider.dart';
import 'meals_grid.dart';

class HomePageBody extends StatelessWidget {
  const HomePageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const FoodSearchInput(),
                const SizedBox(height: 28),

                OffersSlider(),
                const SizedBox(height: 32),

                const Text(
                  "Featured Meals",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),

                const ViewToggleButton(),
                const SizedBox(height: 20),
              ],
            ),
          ),
          MealsGrid(),
        ],
      ),
    );
  }
}

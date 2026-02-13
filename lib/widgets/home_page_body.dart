import 'package:flutter/material.dart';

import 'food_search_input.dart';
import 'offer_slider.dart';
import 'product_grid_view.dart';
import 'product_list_view.dart';
import 'view_toggle_buttons.dart';

class HomePageBody extends StatefulWidget {
  const HomePageBody({super.key});

  @override
  State<HomePageBody> createState() => _HomePageBodyState();
}

class _HomePageBodyState extends State<HomePageBody> {
  bool isGrid = true;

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
                  "Featured Products",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),

                ViewToggleButton(
                  isGrid: isGrid,
                  onChanged: (value) {
                    setState(() => isGrid = value);
                  },
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),

          isGrid ? const ProductGridView() : const ProductListView(),
        ],
      ),
    );
  }
}

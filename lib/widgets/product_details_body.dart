import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'cards_info_widgets.dart';
import 'primary_action_button.dart';
import 'custom_description_widget.dart';
import 'ingredients_section.dart';
import 'product_hero_image.dart';
import 'title_and_price_widget.dart';

class ProductDetailsBody extends StatelessWidget {
  const ProductDetailsBody({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          ProductHeroImage(product: product),
          const SizedBox(height: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView(
                children: [
                  TitleAndPriceWidget(productModel: product),
                  const SizedBox(height: 20),
                  CardsInfoWidgets(productModel: product),
                  const SizedBox(height: 20),
                  CustomDescriptionWidget(product: product),
                  const SizedBox(height: 20),
                  const IngredientsSection(),
                ],
              ),
            ),
          ),
          const PrimaryActionButton(label: "Add To Cart"),
        ],
      ),
    );
  }
}

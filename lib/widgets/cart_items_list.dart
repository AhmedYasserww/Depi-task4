import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'cart_product_tile.dart';

class CartItemsList extends StatelessWidget {
  const CartItemsList({super.key, required this.products});

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return CartProductTile(product: products[index]);
        },
      ),
    );
  }
}

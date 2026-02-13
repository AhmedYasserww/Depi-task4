import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'cart_items_list.dart';
import 'check_out_section.dart';
class CartPageBody extends StatelessWidget {
  const CartPageBody({super.key, required this.products});

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xFFFFF3E0),
            child: Icon(Icons.storefront_outlined),
          ),
          title: const Text(
            "Burger Palace",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            "${products.length} items",
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(height: 12),
        CartItemsList(products: products),
        const CheckoutSection(),
      ],
    );
  }
}

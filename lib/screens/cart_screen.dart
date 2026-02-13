import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/cart_page_body.dart';
import '../widgets/product_grid_view.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final List<ProductModel> products = ProductGridView.productList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: const Text("My Cart"),
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: CartPageBody(products: products),
    );
  }
}

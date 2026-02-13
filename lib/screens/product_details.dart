
import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../widgets/product_details_body.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.productModel});
  final ProductModel productModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
              backgroundColor: Color(0xFFFAFAFA),

      body: ProductDetailsBody(product: productModel),
    );
  }
}

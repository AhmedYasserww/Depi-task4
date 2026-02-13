import 'package:flutter/material.dart';

import '../models/product_model.dart';

class CustomDescriptionWidget extends StatefulWidget {
  const CustomDescriptionWidget({super.key, required this.product});
  final ProductModel product;

  @override
  State<CustomDescriptionWidget> createState() => _CustomDescriptionWidgetState();
}

class _CustomDescriptionWidgetState extends State<CustomDescriptionWidget> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Description",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        Text(
          widget.product.description,
          maxLines: expanded ? null : 2,
          overflow: expanded ? TextOverflow.visible : TextOverflow.ellipsis,
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              expanded = !expanded;
            });
          },
          child: Text(
            expanded ? "Show less" : "Read more",
            style: const TextStyle(
              color: Color(0xFFE53935),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

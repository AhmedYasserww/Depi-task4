import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProductTile extends StatefulWidget {
  const CartProductTile({super.key, required this.product});

  final ProductModel product;

  @override
  State<CartProductTile> createState() => _CartProductTileState();
}

class _CartProductTileState extends State<CartProductTile> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.asset(
          widget.product.image,
          width: 70,
          height: 80,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(
        widget.product.title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 6),
          Text(
            widget.product.description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 4),
          const Text(
            "\$12.5",
            style: TextStyle(color: Color(0xFFE53935)),
          ),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: () {
              setState(() {
                if (quantity > 1) quantity--;
              });
            },
          ),
          Text(quantity.toString()),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              setState(() {
                quantity++;
              });
            },
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductHeroImage extends StatefulWidget {
  const ProductHeroImage({super.key, required this.product});

  final ProductModel product;

  @override
  State<ProductHeroImage> createState() => _ProductHeroImageState();
}

class _ProductHeroImageState extends State<ProductHeroImage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Image.asset(
            widget.product.image,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        _actionButton(
          icon: Icons.arrow_back_ios_new,
          onTap: () => Navigator.pop(context),
          left: 16,
        ),
        _actionButton(
          icon: widget.product.isFavourite
              ? Icons.favorite
              : Icons.favorite_border,
          iconColor:
          widget.product.isFavourite ? Colors.red : Colors.black,
          onTap: () {
            setState(() {
              widget.product.isFavourite =
              !widget.product.isFavourite;
            });
          },
          right: 16,
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = Colors.black,
    double? left,
    double? right,
  }) {
    return Positioned(
      top: 16,
      left: left,
      right: right,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: iconColor),
        ),
      ),
    );
  }
}

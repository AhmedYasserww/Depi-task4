import 'package:flutter/material.dart';
import '../models/slider_model.dart';

class PromoCard extends StatelessWidget {
  const PromoCard({super.key, required this.model});

  final SliderModel model;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: Image.asset(
            model.image,
            height: 150,
            width: 300,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          model.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

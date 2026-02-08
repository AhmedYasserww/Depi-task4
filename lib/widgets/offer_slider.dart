import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import '../models/slider_model.dart';
import 'promo_card.dart';

class OffersSlider extends StatelessWidget {
  OffersSlider({super.key});

  final List<SliderModel> offers = [
    SliderModel(image: 'assets/images/img_1.jpg', title: "Hot Deals"),
    SliderModel(image: 'assets/images/img_1.jpg', title: "Best Seller"),
    SliderModel(image: 'assets/images/img_1.jpg', title: "Limited Offer"),
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 220,
        autoPlay: true,
        enlargeCenterPage: true,
      ),
      items: offers.map((item) {
        return PromoCard(model: item);
      }).toList(),
    );
  }
}

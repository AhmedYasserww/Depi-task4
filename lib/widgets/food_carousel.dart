// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
//
// import '../models/slider_model.dart';
// import 'offer_slider.dart';
//
// class FoodCarousel extends StatelessWidget {
//   FoodCarousel({super.key});
//   final List<SliderModel> offerList = [
//     SliderModel(image: 'assets/images/img_1.jpg', title: "Special Offer"),
//     SliderModel(image: 'assets/images/img_1.jpg', title: "New Big Mac"),
//     SliderModel(image: 'assets/images/img_1.jpg', title: "New Burger Combo"),
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return CarouselSlider(
//       options: CarouselOptions(
//         autoPlay: true,
//         enlargeCenterPage: true,
//         autoPlayInterval: Duration(seconds: 1),
//       ),
//       items: offerList.map((images) {
//         return OffersSlider(offerModel: images);
//       }).toList(),
//     );
//   }
// }

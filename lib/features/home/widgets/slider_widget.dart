import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class SliderWidget extends StatelessWidget {
  const SliderWidget({required this.size, super.key});

  final Size size;

  static const List<String> images = [
    'assets/slider/slider1.png',
    'assets/slider/slider1.png',
    'assets/slider/slider1.png',
  ];

  @override
  Widget build(BuildContext context) => CarouselSlider(
    options: CarouselOptions(
      height: size.height * 0.18,
      autoPlay: true,
      enlargeCenterPage: true,
      autoPlayInterval: const Duration(seconds: 3),
      viewportFraction: 0.83,
    ),
    items: images
        .map(
          (imagePath) => Builder(
            builder: (BuildContext context) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        )
        .toList(),
  );
}

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/responsive_helper.dart';

class SliderWidget extends StatelessWidget {
  const SliderWidget({super.key});

  static const List<String> images = [
    'assets/slider/slider1.png',
    'assets/slider/slider1.png',
    'assets/slider/slider1.png',
  ];

  @override
  Widget build(BuildContext context) => CarouselSlider(
    options: CarouselOptions(
      height: 180.toH,
      autoPlay: true,
      enlargeCenterPage: true,
      autoPlayInterval: const Duration(seconds: 3),
      viewportFraction: 0.83,
    ),
    items: images
        .map(
          (imagePath) => Builder(
            builder: (BuildContext context) => Container(
              margin: EdgeInsets.symmetric(horizontal: 5.toW),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.toR),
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

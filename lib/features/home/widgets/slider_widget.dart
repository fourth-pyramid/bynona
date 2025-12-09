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
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(top: 10.0.toH),
    child: CarouselSlider(
      options: CarouselOptions(
        height: 150.toH,
        autoPlay: true,
        enlargeCenterPage: true,
        autoPlayInterval: const Duration(seconds: 3),
        viewportFraction: 0.84,
      ),
      items: images
          .map(
            (imagePath) => Builder(
              builder: (BuildContext context) => Container(
                margin: EdgeInsetsDirectional.symmetric(horizontal: 5.toW),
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
    ),
  );
}

import 'package:flutter/widgets.dart';

import 'responsive_helper.dart';

double aspectRatioCalculator(
  BoxConstraints constraints, {
  int crossAxisCount = 2,
}) {
  final spacing = 8.toW;
  final width =
      (constraints.maxWidth - (crossAxisCount - 1) * spacing) / crossAxisCount;

  final imageHeight = 100.toH;
  final titleHeight = 20.toH;
  final descriptionHeight = 30.toH;
  // final priceHeight = 40.toH;
  final verticalPadding = 8.toH * 6;
  // final gap = 10.toH;

  final height =
      imageHeight +
      titleHeight +
      descriptionHeight +
      // priceHeight +
      // gap +
      verticalPadding;
  final childAspectRatio = width / height;
  return childAspectRatio;
}

double itemHeightCalculator(
  BoxConstraints constraints, {
  int crossAxisCount = 2,
}) {
  final imageHeight = 205.toH;

  final height = imageHeight;

  return height;
}

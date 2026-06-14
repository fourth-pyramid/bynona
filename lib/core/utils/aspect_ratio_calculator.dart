import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/widgets.dart';

double aspectRatioCalculator(
  BoxConstraints constraints, {
  int crossAxisCount = 2,
}) {
  final spacing = 10.toW;
  final width =
      (constraints.maxWidth - (crossAxisCount - 1) * spacing) / crossAxisCount;

  final imageHeight = 100.toH;
  final titleHeight = 18.toH;
  final descriptionHeight = 30.toH;
  final verticalPadding = 8.toH * 6;

  final height =
      imageHeight + titleHeight + descriptionHeight + verticalPadding;
  final childAspectRatio = width / height;
  return childAspectRatio;
}

double itemHeightCalculator(
  BoxConstraints constraints, {
  int crossAxisCount = 2,
}) {
  final imageHeight = 200.toH;

  final height = imageHeight;

  return height;
}

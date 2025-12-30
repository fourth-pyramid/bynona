import 'package:flutter/material.dart';

class Product {
  Product({
    required this.name,
    required this.price,
    required this.brandIndex,
    required this.colorIndex,
    required this.discount,
    required this.popularity,
    required this.createdAt,
  });
  final String name;
  final double price;
  final int brandIndex;
  final int colorIndex;
  final double discount;
  final int popularity;
  final DateTime createdAt;

  @override
  String toString() =>
      'Product(name: $name, price: $price, brandIndex: $brandIndex, colorIndex: $colorIndex, discount: $discount, popularity: $popularity, createdAt: $createdAt)';
}

enum ProductSort {
  mostPopular,
  nameAZ,
  nameZA,
  priceLowHigh,
  priceHighLow,
  latest,
  featuredDiscounts,
}

class ProductFilter {
  ProductFilter({this.brandIndex, this.priceRange, this.colorIndex});
  final int? brandIndex;
  final RangeValues? priceRange;
  final int? colorIndex;

  bool get isEmpty =>
      brandIndex == null && priceRange == null && colorIndex == null;
}

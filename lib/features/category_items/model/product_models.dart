import 'package:flutter/material.dart';

class Product {
  final String name;
  final double price;
  final int brandIndex;
  final int colorIndex;
  final double discount;
  final int popularity;
  final DateTime createdAt;

  Product({
    required this.name,
    required this.price,
    required this.brandIndex,
    required this.colorIndex,
    required this.discount,
    required this.popularity,
    required this.createdAt,
  });

  @override
  String toString() {
    return 'Product(name: $name, price: $price, brandIndex: $brandIndex, colorIndex: $colorIndex, discount: $discount, popularity: $popularity, createdAt: $createdAt)';
  }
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
  final int? brandIndex;
  final RangeValues? priceRange;
  final int? colorIndex;

  ProductFilter({this.brandIndex, this.priceRange, this.colorIndex});

  bool get isEmpty =>
      brandIndex == null && priceRange == null && colorIndex == null;
}

import 'package:flutter/material.dart';
import 'product_item.dart';

class ProductsListView extends StatelessWidget {
  const ProductsListView({
    required this.height,
    required this.theme,
    super.key,
  });
  final ThemeData theme;
  final double height;

  static const List<Map<String, String>> products = [
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '45,000 جنيه',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '32,000 جنيه',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '8,500 جنيه',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '15,000 جنيه',
      'image': 'assets/products/product1.png',
    },
  ];

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      itemBuilder: (context, index) => ProductItem(
        title: products[index]['title']!,
        price: products[index]['price']!,
        description: products[index]['description']!,
        image: products[index]['image']!,
        theme: theme,
        onTap: () {},
      ),
      separatorBuilder: (context, index) => const SizedBox(width: 8),
      itemCount: products.length,
    ),
  );
}

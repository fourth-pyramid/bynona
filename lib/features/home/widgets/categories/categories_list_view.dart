import 'package:flutter/material.dart';
import 'category_item.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({
    required this.height,
    required this.theme,
    super.key,
  });
  final ThemeData theme;
  final double height;

  static const List<Map<String, String>> categories = [
    {'title': 'موبايلات', 'image': 'assets/categorys/mobile_category.png'},
    {
      'title': 'إكسسوارات الموبايل',
      'image': 'assets/categorys/accessories_category.png',
    },
    {'title': 'ساعات ذكية', 'image': 'assets/categorys/watches_category.png'},
    {
      'title': 'الإلكترونيات الصغيرة',
      'image': 'assets/categorys/electronics_category.png',
    },
  ];

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 15),
      itemExtent: 110,
      itemBuilder: (context, index) => CategoryItem(
        title: categories[index]['title']!,
        image: categories[index]['image']!,
        theme: theme,
        onTap: () {},
      ),
      itemCount: categories.length,
    ),
  );
}

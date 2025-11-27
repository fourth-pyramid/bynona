import 'package:flutter/material.dart';
import '../../core/utils/navigation_helper.dart';
import '../category_items/category_items_view.dart';
import 'widgets/category_list_item.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    final List<Map<String, String>> categories = [
      {
        'title': 'اكسسوارات الموبايل',
        'image': 'assets/categorys/accessories_category.png',
      },
      {
        'title': 'الالكترونيات الصغيرة',
        'image': 'assets/categorys/electronics_category.png',
      },
      {'title': 'موبايلات', 'image': 'assets/categorys/mobile_category.png'},
      {'title': 'ساعات ذكية', 'image': 'assets/categorys/watches_category.png'},
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: size.height * 0.015),
            Center(child: Text('الأقسام', style: theme.textTheme.titleLarge)),
            SizedBox(height: size.height * 0.02),
            Expanded(
              child: ListView.separated(
                itemCount: categories.length,
                separatorBuilder: (context, index) =>
                    SizedBox(height: size.height * 0.002),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return CategoryListItem(
                    image: category['image']!,
                    title: category['title']!,
                    onTap: () {
                      navigateWithTransition(
                        context,
                        CategoryItemsView(category: category['title']!),
                      );
                    },
                    size: size,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

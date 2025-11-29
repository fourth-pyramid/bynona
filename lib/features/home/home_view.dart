import 'package:flutter/material.dart';

import 'widgets/categories/categories_list_view.dart';
import 'widgets/products/product_item.dart';
import 'widgets/products/products_list_view.dart';
import '../../core/utils/widgets/search_text_field.dart';
import 'widgets/show_more_section/show_all_items_widget.dart';
import 'widgets/slider_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key, this.onShowAllSections, });
  final VoidCallback? onShowAllSections;
  static const List<Map<String, String>> products = [
    {
      'title': 'iPhone 15 Pro Max',
      'description': '''
شاشة: Super Retina XDR
مقاس 6.7 بوصة
الكاميرا: ثلاثية بدقة 48 ميجا بكسل
المعالج :A17 pro القوي جدا 
التخزين :256/ 512 جيجا
''',
      'price': '45,000 جنيه',
      'oldPrice': '50,000 جنيه',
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
      'oldPrice': '10,000 جنيه',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '15,000 جنيه',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '45,000 جنيه',
      'oldPrice': '50,000 جنيه',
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
      'oldPrice': '10,000 جنيه',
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
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        toolbarHeight: size.height * 0.09,
        title: SearchTextField(theme: theme),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: size.height * 0.02),
            SliderWidget(size: size),
            SizedBox(height: size.height * 0.015),
            ShowAllItemsWidget(
              theme: theme,
              size: size,
              text: 'الأقسام الرئيسية',
              onPressed: () {
                onShowAllSections?.call();
              },
            ),
            SizedBox(height: size.height * 0.015),
            CategoriesListView(theme: theme, height: size.height * 0.1),
            SizedBox(height: size.height * 0.015),
            ShowAllItemsWidget(
              theme: theme,
              size: size,
              text: 'وصل حديثاً',
              onPressed: () {},
            ),
            SizedBox(height: size.height * 0.015),
            ProductsListView(
              theme: theme,
              height: size.height * 0.35,
              size: size,
            ),
            SizedBox(height: size.height * 0.015),

            ShowAllItemsWidget(
              theme: theme,
              size: size,
              text: 'كل المنتجات',
              onPressed: () {},
            ),
            SizedBox(height: size.height * 0.015),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 4,
                  childAspectRatio: 0.55,
                ),
                itemBuilder: (context, index) => ProductItem(
                  size: size,
                  theme: theme,
                  title: products[index]['title']!,
                  price: products[index]['price']!,
                  oldPrice: products[index]['oldPrice'] ?? '',
                  image: products[index]['image']!,
                  description: products[index]['description']!,
                  onTap: () {},
                  maxLines: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

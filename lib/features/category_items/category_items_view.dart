import 'package:flutter/material.dart';

import '../../core/utils/widgets/custom_button.dart';
import '../../core/utils/widgets/custom_modal_sheet.dart';
import '../../core/utils/widgets/search_text_field.dart';
import '../home/widgets/products/product_item.dart';

class CategoryItemsView extends StatelessWidget {
  const CategoryItemsView({required this.category, super.key});

  final String category;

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
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  iconSize: 20,
                  icon: Icon(Icons.arrow_back_ios, color: theme.primaryColor),
                ),
                Text(
                  category,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha((0.3 * 255).toInt()),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: SearchTextField(theme: theme),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40.0,
                vertical: 10,
              ),
              child: SizedBox(
                height: 30,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/icons/filter.png',
                                width: 24,
                                height: 24,
                              ),
                              const SizedBox(width: 6),
                              Text('تصفيه', style: theme.textTheme.titleMedium),
                            ],
                          ),
                        ),
                      ),
                    ),

                    VerticalDivider(
                      color: Colors.grey.shade600,
                      thickness: 1,
                      width: 20,
                    ),
                    Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          showCustomModalBottomSheet(
                            isScrollControlled: true,
                            context: context,
                            builder: (context) {
                              int selectedOption = 0;
                              final List<String> options = [
                                'الأكثر شيوعا',
                                'أ>ي',
                                'ي<أ',
                                'منخفض إلي مرتفع',
                                'مرتفع إلي منخفض ',
                                'الأحدث',
                                'تخفضيات مميزة ',
                              ];

                              return StatefulBuilder(
                                builder: (context, setState) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            'ترتيب ب ',
                                            style: theme.textTheme.titleLarge,
                                          ),
                                          const Spacer(),
                                          IconButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            icon: const Icon(
                                              Icons.close,
                                              size: 28,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      RadioGroup<int>(
                                        groupValue: selectedOption,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedOption = value!;
                                          });
                                        },
                                        child: Column(
                                          children: List.generate(
                                            options.length,
                                            (index) => RadioListTile<int>(
                                              value: index,
                                              title: Text(options[index]),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      CustomButton(
                                        text: 'تطبيق',
                                        onPressed: () {},
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),

                          child: Row(
                            children: [
                              Image.asset(
                                'assets/icons/sort_vertical.png',
                                width: 24,
                                height: 24,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'ترتيب ب',
                                style: theme.textTheme.titleMedium?.copyWith(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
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
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_button.dart';
import '../../core/utils/widgets/custom_modal_sheet.dart';
import '../../core/utils/widgets/search_text_field.dart';
import '../../core/utils/widgets/product_item.dart';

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
      'price': '45,000',
      'oldPrice': '50,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '32,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '8,500',
      'oldPrice': '10,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '15,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '45,000',
      'oldPrice': '50,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'شسيشيشيشيشسيشسيشيسش سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '32,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '8,500',
      'oldPrice': '10,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '15,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '15,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '15,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '15,000',
      'image': 'assets/products/product1.png',
    },
    {
      'title': 'سماعة بلوتوث عازلة للضوضاء',
      'description': 'بطارية تدوم 20 ساعة وجودة صوت نقية',
      'price': '15,000',
      'image': 'assets/products/product1.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    const String image =
        'https://plus.unsplash.com/premium_photo-1663956066898-282c7609afc9?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';

    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.toW,
                vertical: 10.toH,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.toR),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha((0.3 * 255).toInt()),
                      blurRadius: 10,
                      offset: Offset(0, 4.toH),
                    ),
                  ],
                ),
                child: SearchTextField(theme: theme),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 40.toW,
                vertical: 5.toH,
              ),
              child: SizedBox(
                height: 35.toH,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(12.toR),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12.toR),
                        onTap: () {},
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.toW),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/icons/filter.png',
                                width: 24.toW,
                                height: 24.toH,
                              ),
                              SizedBox(width: 6.toW),
                              Text('تصفيه', style: theme.textTheme.titleMedium),
                            ],
                          ),
                        ),
                      ),
                    ),

                    VerticalDivider(
                      color: Colors.grey.shade600,
                      thickness: 1,
                      width: 20.toW,
                    ),
                    Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(12.toR),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12.toR),
                        onTap: () {
                          showCustomModalBottomSheet(
                            minChildSize: 0.3,
                            initialChildSize: 0.5,
                            maxChildSize: 0.8,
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
                                  padding: EdgeInsets.fromLTRB(
                                    16.toW,
                                    0,
                                    16.toW,
                                    24.toH,
                                  ),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'ترتيب ب ',
                                              style: theme.textTheme.titleLarge,
                                            ),
                                          ],
                                        ),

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
                                        SizedBox(height: 8.toH),
                                        CustomButton(
                                          text: const Text('تطبيق'),
                                          onPressed: () {},
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.toW),

                          child: Row(
                            children: [
                              Image.asset(
                                'assets/icons/sort_vertical.png',
                                width: 24.toW,
                                height: 24.toH,
                              ),
                              SizedBox(width: 6.toW),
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
                padding: EdgeInsets.symmetric(vertical: 5.toH),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    const crossAxisCount = 2;
                    final spacing = 8.toW;
                    final width =
                        (constraints.maxWidth -
                            (crossAxisCount - 1) * spacing) /
                        crossAxisCount;

                    final imageHeight = 80.toH;
                    final titleHeight = 20.toH;
                    final descriptionHeight = 30.toH;
                    final priceHeight = 40.toH;
                    final buttonHeight = 34.toH;
                    final verticalPadding = 8.toH * 6;
                    final gap = 10.toH;
                    final height =
                        imageHeight +
                        titleHeight +
                        descriptionHeight +
                        priceHeight +
                        buttonHeight +
                        gap +
                        verticalPadding;
                    final childAspectRatio = width / height;

                    return GridView.builder(
                      itemCount: products.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,

                        childAspectRatio: childAspectRatio,
                      ),
                      itemBuilder: (context, index) => ProductItem(
                        theme: theme,
                        title: products[index]['title']!,
                        price: products[index]['price']!,
                        oldPrice: products[index]['oldPrice'] ?? '',
                        image: image,
                        description: products[index]['description']!,
                        onTap: () {},
                        maxLines: 5,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

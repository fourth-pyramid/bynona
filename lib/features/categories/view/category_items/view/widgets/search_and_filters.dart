import 'package:flutter/material.dart';

import '../../../../../../core/utils/responsive_helper.dart';
import '../../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../../core/utils/widgets/custom_modal_sheet.dart';
import '../../../../../../core/utils/widgets/search_text_field.dart';

class SearchAndFilters extends StatelessWidget {
  const SearchAndFilters({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Search Field
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 10.toH),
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

        // Filters & Sort Row
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.toW, vertical: 5.toH),
          child: SizedBox(
            height: 35.toH,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Filter Button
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

                // Sort Button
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
                                    Column(
                                      children: List.generate(
                                        options.length,
                                        (index) => RadioListTile<int>(
                                          value: index,
                                          groupValue: selectedOption,
                                          onChanged: (value) {
                                            setState(() {
                                              selectedOption = value!;
                                            });
                                          },
                                          title: Text(options[index]),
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
                          Text('ترتيب ب', style: theme.textTheme.titleMedium),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

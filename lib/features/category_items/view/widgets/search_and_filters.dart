import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_modal_sheet.dart';
import '../../../home/search/view/widets/search_text_field.dart';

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
          padding: EdgeInsetsDirectional.fromSTEB(16.toW, 12.toH, 16.toW, 0),
          child: Material(
            elevation: 3,
            borderRadius: BorderRadius.circular(12.toR),
            shadowColor: Colors.black.withAlpha((0.2 * 255).toInt()),
            child: SearchTextField(theme: theme),
          ),
        ),

        // Filters & Sort Row
        Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 16.toW,
            vertical: 10.toH,
          ),
          child: Row(
            children: [
              // Filter Button
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(12.toR),
                  onTap: () {
                    // TODO: Implement filter functionality
                  },
                  child: Padding(
                    padding: EdgeInsetsDirectional.symmetric(vertical: 10.toH),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/filter.png',
                          width: 20.toW,
                          height: 20.toH,
                          color: theme.textTheme.titleMedium?.color,
                        ),
                        SizedBox(width: 6.toW),
                        Text('تصفيه', style: theme.textTheme.titleMedium),
                      ],
                    ),
                  ),
                ),
              ),

              // Vertical Divider
              Container(
                width: 1, // thickness of the line
                height: 28.toH, // height of the line
                color: Colors.grey.withAlpha((0.5 * 255).toInt()),
                margin: EdgeInsetsDirectional.symmetric(horizontal: 8.toW),
              ),

              // Sort Button
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(12.toR),
                  onTap: () {
                    showCustomModalBottomSheet(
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
                          builder: (context, setState) => RadioGroup<int>(
                            groupValue: selectedOption,
                            onChanged: (value) {
                              setState(() {
                                selectedOption = value!;
                              });
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.symmetric(
                                    horizontal: 12.toW,
                                  ),
                                  child: Text(
                                    'ترتيب ب',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                ),

                                // Radio Options
                                ...List.generate(
                                  options.length,
                                  (index) => RadioListTile<int>(
                                    value: index,
                                    title: Text(options[index]),
                                  ),
                                ),

                                // Apply Button
                                Padding(
                                  padding: EdgeInsetsDirectional.symmetric(
                                    horizontal: 16.0.toW,
                                  ),
                                  child: CustomButton(
                                    text: const Text('تطبيق'),
                                    onPressed: () {
                                      Navigator.pop(context, selectedOption);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ).then((selected) {
                      if (selected != null) {
                        debugPrint('تم اختيار: $selected');
                      }
                    });
                  },

                  child: Padding(
                    padding: EdgeInsetsDirectional.symmetric(vertical: 10.toH),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/sort_vertical.png',
                          width: 20.toW,
                          height: 20.toH,
                          color: theme.textTheme.titleMedium?.color,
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
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_modal_sheet.dart';

class FilterWidget extends StatelessWidget {
  const FilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12.toR),
        onTap: () {
          showCustomModalBottomSheet(
            context: context,
            builder: (context) {
              int selectedBrand = -1;
              RangeValues priceRange = const RangeValues(1000, 15000);
              int selectedColorIndex = -1;

              final List<String> brands = [
                'Samsung',
                'Apple',
                'Huawei',
                'Xiaomi',
                'Oppo',
                'Vivo',
              ];

              final List<Color> colors = [
                const Color(0xFFD35400),
                const Color(0xFFB71C1C),
                Colors.grey,
                Colors.black,
              ];

              return StatefulBuilder(
                builder: (context, setState) => Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Brands
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.toW,
                      ),
                      child: Text(
                        'العلامات التجارية',
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    ...List.generate(
                      brands.length,
                      (index) => RadioListTile<int>(
                        value: index,
                        groupValue: selectedBrand,
                        title: Text(brands[index]),
                        onChanged: (value) =>
                            setState(() => selectedBrand = value!),
                      ),
                    ),

                    /// Price
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.toW,
                        vertical: 8.toH,
                      ),
                      child: Text('السعر', style: theme.textTheme.titleLarge),
                    ),
                    RangeSlider(
                      values: priceRange,
                      min: 100,
                      max: 20000,
                      divisions: 20,
                      labels: RangeLabels(
                        priceRange.start.toInt().toString(),
                        priceRange.end.toInt().toString(),
                      ),
                      onChanged: (values) =>
                          setState(() => priceRange = values),
                    ),

                    /// Colors
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.toW,
                        vertical: 8.toH,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('الخصائص', style: theme.textTheme.titleLarge),
                          const Text('الالوان'),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.toW,
                      ),
                      child: Row(
                        children: List.generate(
                          colors.length,
                          (index) => GestureDetector(
                            onTap: () =>
                                setState(() => selectedColorIndex = index),
                            child: Container(
                              margin: const EdgeInsetsDirectional.only(end: 8),
                              width: 32.toW,
                              height: 32.toW,
                              decoration: BoxDecoration(
                                color: colors[index],
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: selectedColorIndex == index
                                      ? Colors.yellow
                                      : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    /// Apply Button
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 16.toW,
                        vertical: 16.toH,
                      ),
                      child: CustomButton(
                        text: const Text('تطبيق'),
                        onPressed: () {
                          Navigator.pop(context, {
                            'brand': selectedBrand,
                            'price': priceRange,
                            'color': selectedColorIndex,
                          });
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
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
    );
  }
}

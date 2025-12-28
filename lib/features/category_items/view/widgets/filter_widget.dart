import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/product_models.dart';
import '../../view_model/category_items_cubit.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_modal_sheet.dart';
import '../../../../l10n/app_localizations.dart';

class FilterWidget extends StatelessWidget {
  const FilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12.toR),
        onTap: () {
          final cubit = context.read<CategoryItemsCubit>();
          showCustomModalBottomSheet(
            context: context,
            builder: (context) {
              final currentFilter = cubit.state.activeFilter;

              int selectedBrand = currentFilter?.brandIndex ?? -1;
              RangeValues priceRange =
                  currentFilter?.priceRange ?? const RangeValues(1000, 15000);
              int selectedColorIndex = currentFilter?.colorIndex ?? -1;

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
                        localizations.brand_text,
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    RadioGroup<int>(
                      groupValue: selectedBrand,
                      onChanged: (value) =>
                          setState(() => selectedBrand = value!),
                      child: Column(
                        children: List.generate(
                          brands.length,
                          (index) => RadioListTile<int>(
                            value: index,
                            groupValue: selectedBrand,
                            onChanged: (value) =>
                                setState(() => selectedBrand = value!),
                            title: Text(brands[index]),
                          ),
                        ),
                      ),
                    ),

                    /// Price
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 12.toW,
                        vertical: 8.toH,
                      ),
                      child: Text(
                        localizations.prices_text,
                        style: theme.textTheme.titleLarge,
                      ),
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
                          Text(
                            localizations.product_properties_text,
                            style: theme.textTheme.titleLarge,
                          ),
                          Text(localizations.product_colors_text),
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
                        text: Text(localizations.apply_text),
                        onPressed: () {
                          cubit.applyFilter(
                            ProductFilter(
                              brandIndex: selectedBrand == -1
                                  ? null
                                  : selectedBrand,
                              priceRange: priceRange,
                              colorIndex: selectedColorIndex == -1
                                  ? null
                                  : selectedColorIndex,
                            ),
                          );
                          Navigator.pop(context);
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
              Text(
                localizations.filter_text,
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

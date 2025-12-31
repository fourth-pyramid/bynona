import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/product_models.dart';
import '../../view_model/category_items_cubit.dart';
import '../../view_model/category_items_state.dart';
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

    return BlocBuilder<CategoryItemsCubit, CategoryItemsState>(
      builder: (context, state) {
        final hasFilter =
            state.activeFilter != null && !state.activeFilter!.isEmpty;

        return Expanded(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(12.toR),
                onTap: () {
                  final cubit = context.read<CategoryItemsCubit>();
                  showCustomModalBottomSheet(
                    context: context,
                    builder: (context) {
                      final currentFilter = cubit.state.activeFilter;

                      final List<String> availableBrands =
                          cubit.state.availableBrands;
                      final Map<String, List<String>> availableAttributes =
                          cubit.state.availableAttributes;

                      final minPossible = cubit.state.minPrice;
                      final maxPossible = cubit.state.maxPrice;

                      final ValueNotifier<String?> selectedBrandNotifier =
                          ValueNotifier<String?>(currentFilter?.brandName);
                      final ValueNotifier<RangeValues> priceRangeNotifier =
                          ValueNotifier<RangeValues>(
                            currentFilter?.priceRange ??
                                RangeValues(minPossible, maxPossible),
                          );
                      final ValueNotifier<Map<String, String>>
                      selectedAttributesNotifier =
                          ValueNotifier<Map<String, String>>(
                            Map<String, String>.from(
                              currentFilter?.selectedAttributes ?? {},
                            ),
                          );

                      return ValueListenableBuilder<String?>(
                        valueListenable: selectedBrandNotifier,
                        builder: (context, selectedBrand, _) => ValueListenableBuilder<RangeValues>(
                          valueListenable: priceRangeNotifier,
                          builder: (context, priceRange, _) => ValueListenableBuilder<Map<String, String>>(
                            valueListenable: selectedAttributesNotifier,
                            builder: (context, selectedAttributes, _) => SingleChildScrollView(
                              child: Column(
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
                                  RadioGroup<String?>(
                                    groupValue: selectedBrand,
                                    onChanged: (value) =>
                                        selectedBrandNotifier.value = value,
                                    child: Column(
                                      children: List.generate(
                                        availableBrands.length,
                                        (index) => RadioListTile<String?>(
                                          value: availableBrands[index],
                                          title: Text(availableBrands[index]),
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
                                    min: minPossible,
                                    max: maxPossible,
                                    divisions: (maxPossible - minPossible) > 0
                                        ? 20
                                        : null,
                                    labels: RangeLabels(
                                      priceRange.start.toInt().toString(),
                                      priceRange.end.toInt().toString(),
                                    ),
                                    onChanged: (values) =>
                                        priceRangeNotifier.value = values,
                                  ),

                                  /// Dynamic Attributes
                                  ...availableAttributes.entries.map((entry) {
                                    final String key = entry.key;
                                    final List<String> values = entry.value;

                                    // Special case for Color
                                    if (key.toLowerCase() == 'color') {
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.symmetric(
                                                  horizontal: 12.toW,
                                                  vertical: 8.toH,
                                                ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  localizations
                                                      .product_properties_text,
                                                  style: theme
                                                      .textTheme
                                                      .titleLarge,
                                                ),
                                                Text(
                                                  localizations
                                                      .product_colors_text,
                                                ),
                                              ],
                                            ),
                                          ),
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            padding:
                                                EdgeInsetsDirectional.symmetric(
                                                  horizontal: 12.toW,
                                                ),
                                            child: Row(
                                              children: List.generate(values.length, (
                                                index,
                                              ) {
                                                final colorName = values[index];
                                                final Color color =
                                                    _getColorFromName(
                                                      colorName,
                                                    );
                                                final isSelected =
                                                    selectedAttributes[key] ==
                                                    colorName;

                                                return GestureDetector(
                                                  onTap: () {
                                                    final newAttributes =
                                                        Map<
                                                          String,
                                                          String
                                                        >.from(
                                                          selectedAttributes,
                                                        );
                                                    if (isSelected) {
                                                      newAttributes.remove(key);
                                                    } else {
                                                      newAttributes[key] =
                                                          colorName;
                                                    }
                                                    selectedAttributesNotifier
                                                            .value =
                                                        newAttributes;
                                                  },
                                                  child: Container(
                                                    margin:
                                                        const EdgeInsetsDirectional.only(
                                                          end: 12,
                                                        ),
                                                    width: 36.toW,
                                                    height: 36.toW,
                                                    decoration: BoxDecoration(
                                                      color: color,
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: isSelected
                                                            ? theme.primaryColor
                                                            : Colors
                                                                  .grey
                                                                  .shade300,
                                                        width: isSelected
                                                            ? 3
                                                            : 1,
                                                      ),
                                                      boxShadow: [
                                                        if (isSelected)
                                                          BoxShadow(
                                                            color: theme
                                                                .primaryColor
                                                                .withAlpha(
                                                                  (0.3*255).toInt(),
                                                                ),
                                                            blurRadius: 8,
                                                            spreadRadius: 2,
                                                          ),
                                                      ],
                                                    ),
                                                    child: isSelected
                                                        ? Icon(
                                                            Icons.check,
                                                            size: 20.toR,
                                                            color:
                                                                color.computeLuminance() >
                                                                    0.5
                                                                ? Colors.black
                                                                : Colors.white,
                                                          )
                                                        : null,
                                                  ),
                                                );
                                              }),
                                            ),
                                          ),
                                        ],
                                      );
                                    }

                                    // Generic Case (Horizontal Wrap)
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.symmetric(
                                                horizontal: 12.toW,
                                                vertical: 12.toH,
                                              ),
                                          child: Text(
                                            key[0].toUpperCase() +
                                                key.substring(1),
                                            style: theme.textTheme.titleLarge,
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.symmetric(
                                                horizontal: 12.toW,
                                              ),
                                          child: Wrap(
                                            spacing: 8.toW,
                                            runSpacing: 8.toH,
                                            children: values.map((value) {
                                              final isSelected =
                                                  selectedAttributes[key] ==
                                                  value;

                                              return GestureDetector(
                                                onTap: () {
                                                  final newAttributes =
                                                      Map<String, String>.from(
                                                        selectedAttributes,
                                                      );
                                                  if (isSelected) {
                                                    newAttributes.remove(key);
                                                  } else {
                                                    newAttributes[key] = value;
                                                  }
                                                  selectedAttributesNotifier
                                                          .value =
                                                      newAttributes;
                                                },
                                                child: AnimatedContainer(
                                                  duration: const Duration(
                                                    milliseconds: 200,
                                                  ),
                                                  padding:
                                                      EdgeInsetsDirectional.symmetric(
                                                        horizontal: 16.toW,
                                                        vertical: 8.toH,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: isSelected
                                                        ? theme.primaryColor
                                                        : Colors.transparent,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8.toR,
                                                        ),
                                                    border: Border.all(
                                                      color: isSelected
                                                          ? theme.primaryColor
                                                          : Colors
                                                                .grey
                                                                .shade300,
                                                    ),
                                                  ),
                                                  child: Text(
                                                    value,
                                                    style: theme
                                                        .textTheme
                                                        .bodyMedium
                                                        ?.copyWith(
                                                          color: isSelected
                                                              ? Colors.white
                                                              : null,
                                                          fontWeight: isSelected
                                                              ? FontWeight.bold
                                                              : null,
                                                        ),
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      ],
                                    );
                                  }),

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
                                            brandName: selectedBrand,
                                            priceRange: priceRange,
                                            selectedAttributes:
                                                selectedAttributes.isNotEmpty
                                                ? selectedAttributes
                                                : null,
                                          ),
                                        );
                                        Navigator.pop(context);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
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
              if (hasFilter)
                PositionedDirectional(
                  top: -4.toH,
                  end: 0,
                  child: IconButton(
                    onPressed: () =>
                        context.read<CategoryItemsCubit>().resetFilter(),
                    icon: Icon(Icons.close, color: Colors.red, size: 18.toR),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Color _getColorFromName(String name) {
    switch (name.toLowerCase().trim()) {
      case 'red':
      case 'أحمر':
      case 'احمر':
        return Colors.red;
      case 'blue':
      case 'أزرق':
      case 'ازرق':
        return Colors.blue;
      case 'green':
      case 'أخضر':
      case 'اخضر':
        return Colors.green;
      case 'yellow':
      case 'أصفر':
      case 'اصفر':
        return Colors.yellow;
      case 'black':
      case 'balck':
      case 'أسود':
      case 'اسود':
        return Colors.black;
      case 'white':
      case 'أبيض':
      case 'ابيض':
        return Colors.white;
      case 'grey':
      case 'gray':
      case 'رصاصي':
      case 'رصاصى':
      case 'رمادي':
      case 'رمادى':
        return Colors.grey;
      case 'orange':
      case 'برتقالي':
      case 'برتقالى':
        return Colors.orange;
      case 'purple':
      case 'بنفسجي':
      case 'بنفسجى':
      case 'أرجواني':
      case 'ارجواني':
        return Colors.purple;
      case 'brown':
      case 'بني':
      case 'بنى':
        return Colors.brown;
      case 'pink':
      case 'وردي':
      case 'وردى':
      case 'زهري':
      case 'زهرى':
        return Colors.pink;
      case 'gold':
      case 'ذهبي':
      case 'ذهبى':
        return const Color(0xFFFFD700);
      case 'silver':
      case 'فضي':
      case 'فضى':
        return const Color(0xFFC0C0C0);
      case 'beige':
      case 'بيج':
        return const Color(0xFFF5F5DC);
      case 'navy':
      case 'كحلي':
      case 'كحلى':
        return const Color(0xFF000080);
      case 'cyan':
      case 'teal':
      case 'تركواز':
      case 'لبني':
      case 'لبنى':
        return Colors.cyan;
      case 'maroon':
      case 'نبيتي':
      case 'نبيتى':
        return const Color(0xFF800000);
      default:
        return Colors.grey;
    }
  }
}

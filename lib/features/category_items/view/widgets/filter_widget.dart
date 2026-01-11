import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../model/category_items_response/brand.dart';
import '../../model/product_models.dart';
import '../../view_model/category_items_cubit.dart';
import '../../view_model/category_items_state.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_modal_sheet.dart';
import '../../../../l10n/app_localizations.dart';

class _AttributeSection extends StatelessWidget {
  const _AttributeSection({
    required this.title,
    required this.values,
    required this.selectedValues,
    required this.onChanged,
  });

  final String title;
  final List<String> values;
  final Map<String, String> selectedValues;
  final ValueChanged<Map<String, String>> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 12.toW,
            vertical: 12.toH,
          ),
          child: Text(
            title[0].toUpperCase() + title.substring(1),
            style: theme.textTheme.titleLarge,
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 12.toW),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: values
                  .map(
                    (v) => Padding(
                      padding: EdgeInsetsDirectional.only(end: 8.toW),
                      child: _buildItem(context, v),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildItem(BuildContext context, String value) {
    final theme = Theme.of(context);
    final isSelected = selectedValues[title] == value;

    return GestureDetector(
      onTap: () {
        final newAttributes = Map<String, String>.from(selectedValues);
        if (isSelected) {
          newAttributes.remove(title);
        } else {
          newAttributes[title] = value;
        }
        onChanged(newAttributes);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 16.toW,
          vertical: 8.toH,
        ),
        decoration: BoxDecoration(
          color: isSelected ? theme.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(8.toR),
          border: Border.all(
            color: isSelected ? theme.primaryColor : Colors.grey.shade300,
          ),
        ),
        child: Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isSelected ? Colors.white : null,
            fontWeight: isSelected ? FontWeight.bold : null,
          ),
        ),
      ),
    );
  }
}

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

                      final List<Brand> availableBrands =
                          cubit.state.globalBrands.isNotEmpty
                          ? cubit.state.globalBrands
                          : []; // Fallback or handle differently if needed
                      final Map<String, List<String>> availableAttributes =
                          cubit.state.globalAttributes.isNotEmpty
                          ? cubit.state.globalAttributes
                          : cubit.state.availableAttributes;

                      final minPossible = cubit.state.minPrice;
                      final maxPossible = cubit.state.maxPrice;

                      final ValueNotifier<Brand?> selectedBrandNotifier =
                          ValueNotifier<Brand?>(
                            availableBrands.any(
                                  (b) => b.name == currentFilter?.brandName,
                                )
                                ? availableBrands.firstWhere(
                                    (b) => b.name == currentFilter?.brandName,
                                  )
                                : null,
                          );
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

                      return ValueListenableBuilder<Brand?>(
                        valueListenable: selectedBrandNotifier,
                        builder: (context, selectedBrand, _) => ValueListenableBuilder<RangeValues>(
                          valueListenable: priceRangeNotifier,
                          builder: (context, priceRange, _) =>
                              ValueListenableBuilder<Map<String, String>>(
                                valueListenable: selectedAttributesNotifier,
                                builder: (context, selectedAttributes, _) =>
                                    SingleChildScrollView(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          /// Brands
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.symmetric(
                                                  horizontal: 12.toW,
                                                ),
                                            child: Text(
                                              localizations.brand_text,
                                              style: theme.textTheme.titleLarge,
                                            ),
                                          ),
                                          RadioGroup<Brand?>(
                                            groupValue: selectedBrand,
                                            onChanged: (value) =>
                                                selectedBrandNotifier.value =
                                                    value,
                                            child: Column(
                                              children: List.generate(
                                                availableBrands.length,
                                                (
                                                  index,
                                                ) => RadioListTile<Brand?>(
                                                  value: availableBrands[index],
                                                  secondary:
                                                      availableBrands[index]
                                                              .imagePath !=
                                                          null
                                                      ? CachedNetworkImage(
                                                          imageUrl:
                                                              availableBrands[index]
                                                                  .imagePath!,
                                                          width: 24.toW,
                                                          height: 24.toH,
                                                          fit: BoxFit.cover,
                                                          errorWidget:
                                                              (
                                                                context,
                                                                url,
                                                                error,
                                                              ) =>
                                                                  const SizedBox(),
                                                        )
                                                      : null,
                                                  title: Text(
                                                    availableBrands[index]
                                                            .name ??
                                                        '',
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                          /// Price
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.symmetric(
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
                                            divisions:
                                                (maxPossible - minPossible) > 0
                                                ? 20
                                                : null,
                                            labels: RangeLabels(
                                              priceRange.start
                                                  .toInt()
                                                  .toString(),
                                              priceRange.end.toInt().toString(),
                                            ),
                                            onChanged: (values) =>
                                                priceRangeNotifier.value =
                                                    values,
                                          ),

                                          /// Dynamic Attributes
                                          ...availableAttributes.entries.map((
                                            entry,
                                          ) {
                                            final String key = entry.key;
                                            final List<String> values =
                                                entry.value;

                                            // Generic Case
                                            return _AttributeSection(
                                              title: key,
                                              values: values,
                                              selectedValues:
                                                  selectedAttributes,
                                              onChanged: (newAttributes) {
                                                selectedAttributesNotifier
                                                        .value =
                                                    newAttributes;
                                              },
                                            );
                                          }),

                                          /// Apply Button
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.symmetric(
                                                  horizontal: 16.toW,
                                                  vertical: 16.toH,
                                                ),
                                            child: CustomButton(
                                              text: Text(
                                                localizations.apply_text,
                                              ),
                                              onPressed: () {
                                                cubit.applyFilter(
                                                  ProductFilter(
                                                    brandName:
                                                        selectedBrand?.name,
                                                    priceRange: priceRange,
                                                    selectedAttributes:
                                                        selectedAttributes
                                                            .isNotEmpty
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
}

import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_button.dart';
import 'package:bynona/core/widgets/custom_modal_sheet.dart';
import 'package:bynona/features/category_items/models/attribute_model.dart';
import 'package:bynona/features/category_items/models/category_items_response/brand.dart';
import 'package:bynona/features/category_items/models/product_models.dart';
import 'package:bynona/features/category_items/viewmodels/category_items_cubit.dart';
import 'package:bynona/features/category_items/viewmodels/category_items_state.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class _AttributeSection extends StatelessWidget {
  const _AttributeSection({
    required this.title,
    required this.values,
    required this.selectedIds,
    required this.onChanged,
  });

  final String title;
  final List<AttributeValue> values;
  final Set<int> selectedIds;
  final ValueChanged<Set<int>> onChanged;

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
          child: Row(
            children: [
              Text(title, style: theme.textTheme.titleLarge),
              if (selectedIds.isNotEmpty) ...[
                SizedBox(width: 8.toW),
                Container(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 8.toW,
                    vertical: 4.toH,
                  ),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: BorderRadius.circular(12.toR),
                  ),
                  child: Text(
                    '${selectedIds.length}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 12.toW),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: values
                  .map(
                    (attrValue) => Padding(
                      padding: EdgeInsetsDirectional.only(end: 8.toW),
                      child: _buildChip(context, attrValue),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChip(BuildContext context, AttributeValue attrValue) {
    final theme = Theme.of(context);
    final isSelected = selectedIds.contains(attrValue.id);

    return GestureDetector(
      onTap: () {
        final newSelection = Set<int>.from(selectedIds);
        if (isSelected) {
          newSelection.remove(attrValue.id);
        } else {
          newSelection.add(attrValue.id);
        }
        onChanged(newSelection);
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
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) ...[
              Icon(Icons.check, size: 16.toR, color: Colors.white),
              SizedBox(width: 4.toW),
            ],
            Text(
              attrValue.value,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isSelected ? Colors.white : null,
                fontWeight: isSelected ? FontWeight.bold : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FilterWidget extends StatelessWidget {
  const FilterWidget({super.key});

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<CategoryItemsCubit, CategoryItemsState>(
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
                unawaited(
                  showCustomModalBottomSheet<void>(
                    context: context,
                    builder: (context) {
                    final currentFilter = cubit.state.activeFilter;

                    final availableBrands =
                        cubit.state.globalBrands;
                    final availableAttributes =
                        cubit.state.globalAttributes;

                    final minPossible = cubit.state.minPrice;
                    final maxPossible = cubit.state.maxPrice;

                    final selectedBrandNotifier =
                        ValueNotifier<Brand?>(
                          availableBrands.any(
                                (b) => b.id == currentFilter?.brandId,
                              )
                              ? availableBrands.firstWhere(
                                  (b) => b.id == currentFilter?.brandId,
                                )
                              : null,
                        );
                    final priceRangeNotifier =
                        ValueNotifier<RangeValues>(
                          currentFilter?.priceRange ??
                              RangeValues(minPossible, maxPossible),
                        );

                    // Map of attribute key to selected IDs
                    final initialSelections = <String, Set<int>>{};
                    if (currentFilter?.attributeIds != null) {
                      // Rebuild the selections map from the flat list of IDs
                      for (final attr in availableAttributes) {
                        final matchingIds = attr.values
                            .where(
                              (v) =>
                                  currentFilter!.attributeIds!.contains(v.id),
                            )
                            .map((v) => v.id)
                            .toSet();
                        if (matchingIds.isNotEmpty) {
                          initialSelections[attr.key] = matchingIds;
                        }
                      }
                    }

                    final selectedAttributesNotifier =
                        ValueNotifier<Map<String, Set<int>>>(initialSelections);

                    return ValueListenableBuilder<Brand?>(
                      valueListenable: selectedBrandNotifier,
                      builder: (context, selectedBrand, _) => ValueListenableBuilder<RangeValues>(
                        valueListenable: priceRangeNotifier,
                        builder: (context, priceRange, _) =>
                            ValueListenableBuilder<Map<String, Set<int>>>(
                              valueListenable: selectedAttributesNotifier,
                              builder: (context, selectedAttributes, _) => Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Header with close button
                                  Padding(
                                    padding: EdgeInsetsDirectional.symmetric(
                                      horizontal: 16.toW,
                                      vertical: 12.toH,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          context.l10n.filter_text,
                                          style: context
                                              .theme
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                        IconButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          icon: Icon(Icons.close, size: 24.toR),
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Divider(height: 1.toH),

                                  // Scrollable content
                                  Flexible(
                                    child: SingleChildScrollView(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          /// Brands
                                          if (availableBrands.isNotEmpty) ...[
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.symmetric(
                                                    horizontal: 12.toW,
                                                    vertical: 8.toH,
                                                  ),
                                              child: Text(
                                                context.l10n.brand_text,
                                                style: context
                                                    .theme
                                                    .textTheme
                                                    .titleLarge,
                                              ),
                                            ),
                                            RadioGroup<Brand?>(
                                              groupValue: selectedBrand,
                                              onChanged: (value) =>
                                                  selectedBrandNotifier.value =
                                                      value,
                                              child: Column(
                                                children: [
                                                  // Add "All Brands" option
                                                  const RadioListTile<Brand?>(
                                                    value: null,
                                                    title: Text('All Brands'),
                                                  ),
                                                  ...List.generate(
                                                    availableBrands.length,
                                                    (index) {
                                                      final brand =
                                                          availableBrands[index];
                                                      return RadioListTile<
                                                        Brand?
                                                      >(
                                                        value: brand,
                                                        secondary:
                                                            brand.imagePath !=
                                                                null
                                                            ? CachedNetworkImage(
                                                                imageUrl: brand
                                                                    .imagePath!,
                                                                width: 24.toW,
                                                                height: 24.toH,
                                                                fit: BoxFit
                                                                    .cover,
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
                                                          brand.name ?? '',
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],

                                          /// Price
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.symmetric(
                                                  horizontal: 12.toW,
                                                  vertical: 8.toH,
                                                ),
                                            child: Text(
                                              context.l10n.prices_text,
                                              style: context
                                                  .theme
                                                  .textTheme
                                                  .titleLarge,
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.symmetric(
                                                  horizontal: 16.toW,
                                                  vertical: 8.toH,
                                                ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                _buildPriceLabel(
                                                  priceRange.start,
                                                  context.theme,
                                                ),
                                                _buildPriceLabel(
                                                  priceRange.end,
                                                  context.theme,
                                                ),
                                              ],
                                            ),
                                          ),
                                          RangeSlider(
                                            values: priceRange,
                                            min: minPossible,
                                            max: maxPossible,
                                            activeColor:
                                                context.theme.primaryColor,
                                            inactiveColor: context
                                                .theme
                                                .primaryColor
                                                .withAlpha((0.2 * 255).toInt()),
                                            divisions:
                                                (maxPossible - minPossible) > 0
                                                ? (maxPossible - minPossible)
                                                      .toInt()
                                                      .clamp(1, 100)
                                                : null,
                                            onChanged: (values) =>
                                                priceRangeNotifier.value =
                                                    values,
                                          ),

                                          /// Dynamic Attributes
                                          ...availableAttributes.map((attr) {
                                            final selectedIds =
                                                selectedAttributes[attr.key] ??
                                                {};

                                            return _AttributeSection(
                                              title: attr.key,
                                              values: attr.values,
                                              selectedIds: selectedIds,
                                              onChanged: (newIds) {
                                                final newMap =
                                                    Map<String, Set<int>>.from(
                                                      selectedAttributes,
                                                    );
                                                if (newIds.isEmpty) {
                                                  newMap.remove(attr.key);
                                                } else {
                                                  newMap[attr.key] = newIds;
                                                }
                                                selectedAttributesNotifier
                                                        .value =
                                                    newMap;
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
                                                context.l10n.apply_text,
                                              ),
                                              onPressed: () {
                                                // Flatten all selected attribute IDs into a single list
                                                final flatAttributeIds = <int>[];
                                                for (final ids
                                                    in selectedAttributes
                                                        .values) {
                                                  flatAttributeIds.addAll(ids);
                                                }

                                                cubit.applyFilter(
                                                  ProductFilter(
                                                    brandId: selectedBrand?.id,
                                                    priceRange: priceRange,
                                                    attributeIds:
                                                        flatAttributeIds
                                                            .isNotEmpty
                                                        ? flatAttributeIds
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
                                ],
                              ),
                            ),
                      ),
                    );
                  },
                ));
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
                      color: context.theme.textTheme.titleMedium?.color,
                    ),
                    SizedBox(width: 6.toW),
                    Text(
                      context.l10n.filter_text,
                      style: context.theme.textTheme.titleMedium,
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

  Widget _buildPriceLabel(double value, ThemeData theme) => Container(
    padding: EdgeInsetsDirectional.symmetric(
      horizontal: 12.toW,
      vertical: 6.toH,
    ),
    decoration: BoxDecoration(
      color: theme.primaryColor.withAlpha((0.1 * 255).toInt()),
      borderRadius: BorderRadius.circular(8.toR),
      border: Border.all(
        color: theme.primaryColor.withAlpha((0.3 * 255).toInt()),
      ),
    ),
    child: Text(
      '${value.toInt()} EGP',
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.primaryColor,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

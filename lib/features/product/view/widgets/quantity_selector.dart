import 'package:flutter/material.dart';

import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/responsive_helper.dart';

class QuantitySelector extends StatelessWidget {
  const QuantitySelector({
    required this.selectedQuantity,
    required this.onQuantityChanged,
    this.minQuantity = 1,
    this.maxQuantity,
    super.key,
  });

  final int selectedQuantity;
  final int minQuantity;
  final int? maxQuantity;
  final ValueChanged<int> onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    final int limit = maxQuantity ?? (minQuantity + 10);
    final int effectiveLimit = limit < minQuantity ? minQuantity : limit;

    final int displayLimit = (effectiveLimit - minQuantity + 1) > 50
        ? minQuantity + 49
        : effectiveLimit;

    final List<int> quantities = List.generate(
      displayLimit - minQuantity + 1,
      (index) => minQuantity + index,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.toW),
          child: Text(
            context.l10n.quantity_text,
            style: context.theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 8.toH),
        SizedBox(
          height: 44.toH,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: quantities.length,
            separatorBuilder: (context, index) => SizedBox(width: 10.toW),
            itemBuilder: (context, index) {
              final quantity = quantities[index];
              final isSelected = quantity == selectedQuantity;

              return GestureDetector(
                onTap: () => onQuantityChanged(quantity),
                child: Container(
                  width: 44.toW,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? context.theme.primaryColor
                        : context.theme.cardColor,
                    borderRadius: BorderRadius.circular(10.toR),
                    border: Border.all(
                      color: isSelected
                          ? context.theme.primaryColor
                          : Colors.grey.shade400,
                      width: 0.5.toW,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '$quantity',
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected ? Colors.white : null,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

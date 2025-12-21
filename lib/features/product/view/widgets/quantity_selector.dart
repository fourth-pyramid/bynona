import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../l10n/app_localizations.dart';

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
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final int limit = maxQuantity ?? (minQuantity + 10);
    final int effectiveLimit = limit < minQuantity ? minQuantity : limit;

    final int displayLimit = (effectiveLimit - minQuantity + 1) > 50
        ? minQuantity + 49
        : effectiveLimit;

    final List<int> quantities = List.generate(
      displayLimit - minQuantity + 1,
      (index) => minQuantity + index,
    );

    return Container(
      height: 52.toH,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.toR),
      ),
      child: PopupMenuButton<int>(
        initialValue: selectedQuantity,
        onSelected: onQuantityChanged,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.toR),
        ),
        itemBuilder: (context) => quantities
            .map(
              (quantity) => PopupMenuItem<int>(
                value: quantity,
                child: Center(
                  child: Text(
                    '$quantity',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: quantity == selectedQuantity
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: quantity == selectedQuantity
                          ? Theme.of(context).primaryColor
                          : null,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.toW),
          child: Column(
            children: [
              Text(
                localizations.quantity_text,
                style: theme.textTheme.bodySmall,
              ),
              Text(
                '$selectedQuantity',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

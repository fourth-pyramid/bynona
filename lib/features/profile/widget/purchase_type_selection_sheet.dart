import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../wholesale_or_retail/view_model/price_mode_cubit.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../l10n/app_localizations.dart';

class PurchaseTypeSelectionSheet extends StatelessWidget {
  const PurchaseTypeSelectionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocBuilder<PriceModeCubit, PriceModeState>(
      builder: (context, state) => Container(
        padding: EdgeInsets.all(20.toH),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              localizations.choose_your_type_of_shopping,
              style: theme.textTheme.titleLarge,
            ),
            SizedBox(height: 20.toH),
            RadioGroup<PriceMode>(
              groupValue: state.mode,
              onChanged: (value) {}, // Managed by individual options
              child: Column(
                children: [
                  _buildOption(
                    context,
                    title: localizations.wholesale_text,
                    mode: PriceMode.wholesale,
                    currentMode: state.mode,
                  ),
                  SizedBox(height: 10.toH),
                  _buildOption(
                    context,
                    title: localizations.retail_text,
                    mode: PriceMode.retail,
                    currentMode: state.mode,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.toH),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required String title,
    required PriceMode mode,
    required PriceMode currentMode,
  }) {
    final theme = Theme.of(context);
    final isSelected = mode == currentMode;
    final localizations = AppLocalizations.of(context)!;

    return InkWell(
      onTap: isSelected
          ? null
          : () => _showConfirmationDialog(context, mode, localizations),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 2.toH),
        child: Row(
          children: [
            Radio<PriceMode>(value: mode, activeColor: theme.primaryColor),
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? theme.primaryColor : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmationDialog(
    BuildContext context,
    PriceMode newMode,
    AppLocalizations localizations,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(localizations.change_purchase_type_confirmation_title),
        content: Text(localizations.change_purchase_type_confirmation_message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(localizations.cancel_text),
          ),
          TextButton(
            onPressed: () {
              context.read<PriceModeCubit>().setPriceMode(newMode);
              Navigator.pop(dialogContext); // Close dialog
              Navigator.pop(context); // Close bottom sheet
            },
            child: Text(localizations.confirm_text),
          ),
        ],
      ),
    );
  }
}

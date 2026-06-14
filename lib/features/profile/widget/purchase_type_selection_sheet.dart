import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/features/wholesale_or_retail/view_model/price_mode_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PurchaseTypeSelectionSheet extends StatelessWidget {
  const PurchaseTypeSelectionSheet({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<PriceModeCubit, PriceModeState>(
        builder: (context, state) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              context.l10n.choose_your_type_of_shopping,
              style: context.theme.textTheme.titleLarge,
            ),
            SizedBox(height: 10.toH),
            RadioGroup<PriceMode>(
              groupValue: state.mode,
              onChanged: (value) {},
              child: Column(
                children: [
                  _buildOption(
                    context,
                    title: context.l10n.wholesale_text,
                    mode: PriceMode.wholesale,
                    currentMode: state.mode,
                  ),
                  SizedBox(height: 10.toH),
                  _buildOption(
                    context,
                    title: context.l10n.retail_text,
                    mode: PriceMode.retail,
                    currentMode: state.mode,
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _buildOption(
    BuildContext context, {
    required String title,
    required PriceMode mode,
    required PriceMode currentMode,
  }) {
    final isSelected = mode == currentMode;

    return InkWell(
      onTap: isSelected ? null : () => _showConfirmationDialog(context, mode),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 2.toH),
        child: Row(
          children: [
            Radio<PriceMode>(
              value: mode,
              activeColor: context.theme.primaryColor,
            ),
            Expanded(
              child: Text(
                title,
                style: context.theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? context.theme.primaryColor : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmationDialog(BuildContext context, PriceMode newMode) {
    unawaited(
      showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(context.l10n.change_purchase_type_confirmation_title),
          content: Text(context.l10n.change_purchase_type_confirmation_message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.cancel_text),
            ),
            TextButton(
              onPressed: () {
                context.read<PriceModeCubit>().setPriceMode(newMode);
                Navigator.pop(dialogContext); // Close dialog
                Navigator.pop(context); // Close bottom sheet
              },
              child: Text(context.l10n.confirm_text),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/features/setting_profile/view_model/language_cubit/language_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageSelectionSheet extends StatelessWidget {
  const LanguageSelectionSheet({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, state) {
          final currentLocale = state.locale;
          return Column(
            children: [
              _buildLanguageOption(
                context,
                title: context.l10n.english_text,
                value: const Locale('en'),
                groupValue: currentLocale,
                flagText: '🇺🇸',
              ),
              _buildLanguageOption(
                context,
                title: context.l10n.arabic_text,
                value: const Locale('ar'),
                groupValue: currentLocale,
                flagText: '🇪🇬',
              ),
            ],
          );
        },
      );

  Widget _buildLanguageOption(
    BuildContext context, {
    required String title,
    required Locale value,
    required Locale groupValue,
    required String flagText,
  }) {
    final isSelected = value.languageCode == groupValue.languageCode;
    return ListTile(
      onTap: () {
        if (isSelected) {
          Navigator.pop(context);
          return;
        }

        unawaited(context.read<LanguageCubit>().changeLanguage(value));
        Navigator.pop(context);
      },
      leading: Text(flagText, style: const TextStyle(fontSize: 24)),
      title: Text(
        title,
        style: context.theme.textTheme.bodyLarge?.copyWith(
          color: isSelected ? context.theme.primaryColor : null,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle, color: context.theme.primaryColor)
          : null,
    );
  }
}

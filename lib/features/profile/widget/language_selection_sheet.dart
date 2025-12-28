import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../setting_profile/view_model/language_cubit/language_cubit.dart';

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
                title: AppLocalizations.of(context)!.english_text,
                value: const Locale('en'),
                groupValue: currentLocale,
                flagText: '🇺🇸',
              ),
              _buildLanguageOption(
                context,
                title: AppLocalizations.of(context)!.arabic_text,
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

        context.read<LanguageCubit>().changeLanguage(value);
        Navigator.pop(context);
      },
      leading: Text(flagText, style: const TextStyle(fontSize: 24)),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: isSelected ? Theme.of(context).primaryColor : null,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle, color: Theme.of(context).primaryColor)
          : null,
    );
  }
}

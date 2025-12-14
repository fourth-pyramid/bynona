import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../setting_profile/view_model/theme_cubit/theme_cubit.dart';

class ThemeSelectionSheet extends StatelessWidget {
  const ThemeSelectionSheet({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<ThemeCubit, ThemeState>(
    builder: (context, state) {
      final currentTheme = state.themeMode;
      return Column(
        children: [
          _buildThemeOption(
            context,
            title: AppLocalizations.of(context)!.light_mode_text,
            value: ThemeMode.light,
            groupValue: currentTheme,
            icon: Icons.light_mode_outlined,
          ),
          _buildThemeOption(
            context,
            title: AppLocalizations.of(context)!.dark_mode_text,
            value: ThemeMode.dark,
            groupValue: currentTheme,
            icon: Icons.dark_mode_outlined,
          ),
          _buildThemeOption(
            context,
            title: AppLocalizations.of(context)!.system_mode_text,
            value: ThemeMode.system,
            groupValue: currentTheme,
            icon: Icons.phone_android_outlined,
          ),
        ],
      );
    },
  );

  Widget _buildThemeOption(
    BuildContext context, {
    required String title,
    required ThemeMode value,
    required ThemeMode groupValue,
    required IconData icon,
  }) {
    final isSelected = value == groupValue;
    return ListTile(
      onTap: () {
        context.read<ThemeCubit>().setThemeMode(value);
        Navigator.pop(context);
      },
      leading: Icon(
        icon,
        color: isSelected ? Theme.of(context).primaryColor : Colors.grey,
      ),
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

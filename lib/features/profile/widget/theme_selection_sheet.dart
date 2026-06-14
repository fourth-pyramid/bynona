import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/features/setting_profile/view_model/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
            title: context.l10n.light_mode_text,
            value: ThemeMode.light,
            groupValue: currentTheme,
            icon: Icons.light_mode_outlined,
          ),
          _buildThemeOption(
            context,
            title: context.l10n.dark_mode_text,
            value: ThemeMode.dark,
            groupValue: currentTheme,
            icon: Icons.dark_mode_outlined,
          ),
          _buildThemeOption(
            context,
            title: context.l10n.system_mode_text,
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
        unawaited(context.read<ThemeCubit>().setThemeMode(value));
        Navigator.pop(context);
      },
      leading: Icon(
        icon,
        color: isSelected ? context.theme.primaryColor : Colors.grey,
      ),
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

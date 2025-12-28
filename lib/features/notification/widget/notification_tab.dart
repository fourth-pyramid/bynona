import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

class NotificationTabs extends StatelessWidget {
  const NotificationTabs({
    required this.selectedIndex,
    required this.onChanged,
    this.allCount = 0,
    this.ordersCount = 0,
    this.offersCount = 0,
    this.alertsCount = 0,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final int allCount;
  final int ordersCount;
  final int offersCount;
  final int alertsCount;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _buildTab(
            context: context,
            title: localizations.all_tab_text,
            count: allCount,
            index: 0,
          ),
          const SizedBox(width: 8),
          _buildTab(
            context: context,
            title: localizations.orders_text,
            count: ordersCount,
            index: 1,
          ),
          const SizedBox(width: 8),
          _buildTab(
            context: context,
            title: localizations.offers_tab_text,
            count: offersCount,
            index: 2,
          ),
          const SizedBox(width: 8),
          _buildTab(
            context: context,
            title: localizations.alerts_tab_text,
            count: alertsCount,
            index: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildTab({
    required String title,
    required BuildContext context,
    required int count,
    required int index,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bool isSelected = selectedIndex == index;
    final String displayText = count > 0 ? '$title ($count)' : title;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected
                ? theme.primaryColor
                : (isDark ? const Color(0xFF1E1E1E) : Colors.grey[200]),
            borderRadius: BorderRadius.circular(20),
            border: isDark && !isSelected
                ? Border.all(color: Colors.grey.withAlpha(50))
                : null,
          ),
          child: Text(
            displayText,
            style: TextStyle(
              color: isSelected
                  ? Colors.black
                  : (isDark ? Colors.white70 : Colors.grey[700]),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

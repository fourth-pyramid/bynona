import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../l10n/app_localizations.dart';
import '../model/notification_model.dart';
import '../view_model/notification_cubit.dart';
import '../view_model/notification_state.dart';
import 'notification_item.dart';

class NotificationList extends StatelessWidget {
  const NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return BlocSelector<
      NotificationCubit,
      NotificationState,
      List<NotificationModel>
    >(
      selector: (state) {
        if (state.status == NotificationStatus.success) {
          return state.filteredNotifications;
        }
        return [];
      },
      builder: (context, filtered) {
        if (filtered.isEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(32.toW),
              child: Text(
                localizations.no_notifications_message_text,
                style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
              ),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: filtered.length + 1,
          itemBuilder: (context, index) {
            if (index == filtered.length) {
              return Column(
                children: [
                  SizedBox(height: 16.toH),
                  _buildMarkAllReadButton(context),
                  SizedBox(height: 24.toH),
                ],
              );
            }
            final n = filtered[index];
            return NotificationItem(key: ValueKey(n.id), notification: n);
          },
        );
      },
    );
  }

  Widget _buildMarkAllReadButton(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final localizations = AppLocalizations.of(context)!;

    return Center(
      child: Column(
        children: [
          Container(
            width: 56.toW,
            height: 56.toW,
            decoration: BoxDecoration(
              color: isDark ? theme.cardColor : Colors.white,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: theme.primaryColor, blurRadius: 15)],
            ),
            child: Icon(
              Icons.check,
              color: isDark ? Colors.white : Colors.black87,
              size: 28.toW,
            ),
          ),
          SizedBox(height: 12.toH),
          Text(
            localizations.all_caught_up_message_text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodyMedium?.color?.withAlpha(150),
            ),
          ),
        ],
      ),
    );
  }
}

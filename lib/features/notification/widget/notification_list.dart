import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/features/notification/view_model/notification_cubit.dart';
import 'package:bynona/features/notification/view_model/notification_state.dart';
import 'package:bynona/features/notification/widget/notification_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationList extends StatefulWidget {
  const NotificationList({super.key});

  @override
  State<NotificationList> createState() => _NotificationListState();
}

class _NotificationListState extends State<NotificationList> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      unawaited(context.read<NotificationCubit>().loadMoreNotifications());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<NotificationCubit, NotificationState>(
        buildWhen: (previous, current) =>
            previous.filteredNotifications != current.filteredNotifications ||
            previous.status != current.status ||
            previous.isFetchingMore != current.isFetchingMore,
        builder: (context, state) {
          final filtered = state.filteredNotifications;
          if (filtered.isEmpty && state.status == NotificationStatus.success) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(32.toW),
                child: Text(
                  context.l10n.no_notifications_message_text,
                  style: context.theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ),
            );
          }

          return ListView.builder(
            controller: _scrollController,
            padding: EdgeInsets.zero,
            itemCount: filtered.length + 1,
            itemBuilder: (context, index) {
              if (index == filtered.length) {
                if (state.isFetchingMore) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.toH),
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }
                if (state.currentPage >= state.lastPage &&
                    filtered.isNotEmpty) {
                  return Column(
                    children: [
                      SizedBox(height: 16.toH),
                      _buildMarkAllReadButton(context),
                      SizedBox(height: 24.toH),
                    ],
                  );
                }
                return const SizedBox.shrink();
              }
              final n = filtered[index];
              return NotificationItem(key: ValueKey(n.id), notification: n);
            },
          );
        },
      );

  Widget _buildMarkAllReadButton(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;

    return Center(
      child: Column(
        children: [
          Container(
            width: 56.toW,
            height: 56.toW,
            decoration: BoxDecoration(
              color: isDark ? context.theme.cardColor : Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: context.theme.primaryColor.withValues(alpha: 0.3),
                  blurRadius: 15,
                ),
              ],
            ),
            child: Icon(
              Icons.check,
              color: isDark ? Colors.white : Colors.black87,
              size: 28.toW,
            ),
          ),
          SizedBox(height: 12.toH),
          Text(
            context.l10n.all_caught_up_message_text,
            style: context.theme.textTheme.bodyMedium?.copyWith(
              color: context.theme.textTheme.bodyMedium?.color?.withAlpha(150),
            ),
          ),
        ],
      ),
    );
  }
}

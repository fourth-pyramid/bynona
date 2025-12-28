import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/service/service_locator.dart';
import '../../../l10n/app_localizations.dart';
import 'view_model/notification_cubit.dart';
import 'view_model/notification_state.dart';
import 'widget/notification_item.dart';
import 'widget/notification_list.dart';
import 'widget/notification_tab.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => getIt<NotificationCubit>()..getNotifications(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(localizations.notifications_text),
          centerTitle: true,
        ),
        body: BlocBuilder<NotificationCubit, NotificationState>(
          builder: (context, state) {
            if (state is NotificationLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is NotificationError) {
              return Center(child: Text(state.message));
            } else if (state is NotificationSuccess) {
              final notifications = state.notifications;
              return Column(
                children: [
                  NotificationTabs(
                    selectedIndex: selectedIndex,
                    allCount: notifications.length,
                    ordersCount: notifications
                        .where((n) => n.type == NotificationType.order_status)
                        .length,
                    offersCount: notifications
                        .where(
                          (n) =>
                              n.type == NotificationType.cart_offer ||
                              n.type == NotificationType.favorite_offer ||
                              n.type == NotificationType.specialOffer,
                        )
                        .length,
                    alertsCount: notifications
                        .where(
                          (n) =>
                              n.type == NotificationType.low_stock ||
                              n.type == NotificationType.low_stock_favorite ||
                              n.type == NotificationType.limitedStock,
                        )
                        .length,
                    onChanged: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: NotificationList(
                        selectedIndex: selectedIndex,
                        notifications: notifications,
                      ),
                    ),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

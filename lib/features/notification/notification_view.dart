import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.notifications_text),
        centerTitle: true,
      ),
      body: Column(
        children: [
          NotificationTabs(
            selectedIndex: selectedIndex,
            allCount: NotificationList.allNotifications.length,
            ordersCount: NotificationList.allNotifications
                .where(
                  (n) =>
                      n.type == NotificationType.orderConfirmed ||
                      n.type == NotificationType.orderShipped ||
                      n.type == NotificationType.paymentSuccess,
                )
                .length,
            offersCount: NotificationList.allNotifications
                .where(
                  (n) =>
                      n.type == NotificationType.specialOffer ||
                      n.type == NotificationType.reward ||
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
              child: NotificationList(selectedIndex: selectedIndex),
            ),
          ),
        ],
      ),
    );
  }
}

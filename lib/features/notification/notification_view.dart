import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import '../../../core/service/service_locator.dart';
import '../../../l10n/app_localizations.dart';
import 'view_model/notification_cubit.dart';
import 'view_model/notification_state.dart';
import 'widget/notification_list.dart';
import 'widget/notification_tab.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => getIt<NotificationCubit>()..getNotifications(),
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text(localizations.notifications_text),
            centerTitle: true,
          ),
          body: InternetStateManager(
            noInternetScreen: const NoInternetScreen(),
            onRestoreInternetConnection: () =>
                context.read<NotificationCubit>().getNotifications(),
            child: BlocBuilder<NotificationCubit, NotificationState>(
              buildWhen: (previous, current) =>
                  previous.status != current.status,
              builder: (context, state) {
                if (state.status == NotificationStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state.status == NotificationStatus.failure) {
                  return Center(child: Text(state.errorMessage ?? ''));
                } else if (state.status == NotificationStatus.success) {
                  return Column(
                    children: [
                      BlocSelector<
                        NotificationCubit,
                        NotificationState,
                        ({
                          int index,
                          int all,
                          int orders,
                          int offers,
                          int alerts,
                        })
                      >(
                        selector: (state) {
                          if (state.status == NotificationStatus.success) {
                            return (
                              index: state.selectedIndex,
                              all: state.allCount,
                              orders: state.ordersCount,
                              offers: state.offersCount,
                              alerts: state.alertsCount,
                            );
                          }
                          return (
                            index: 0,
                            all: 0,
                            orders: 0,
                            offers: 0,
                            alerts: 0,
                          );
                        },
                        builder: (context, data) => NotificationTabs(
                          selectedIndex: data.index,
                          allCount: data.all,
                          ordersCount: data.orders,
                          offersCount: data.offers,
                          alertsCount: data.alerts,
                          onChanged: (index) {
                            context.read<NotificationCubit>().setSelectedIndex(
                              index,
                            );
                          },
                        ),
                      ),
                      const Expanded(child: NotificationList()),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }
}

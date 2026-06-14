import 'dart:async';

import 'package:bynona/core/di/locator.dart';
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_form_field.dart';
import 'package:bynona/features/orders/view/widgets/order_card.dart';
import 'package:bynona/features/orders/view/widgets/order_details_view.dart';
import 'package:bynona/features/orders/view_model/orders_cubit/orders_cubit.dart';
import 'package:bynona/features/orders/view_model/orders_cubit/orders_state.dart';
import 'package:bynona/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:intl/intl.dart';

class OrderView extends StatelessWidget {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) {
      final cubit = getIt<OrdersCubit>();
      unawaited(cubit.getOrders());
      return cubit;
    },
    child: Builder(
      builder: (context) => Scaffold(
        appBar: AppBar(title: Text(context.l10n.orders_text)),
        body: InternetStateManager(
          onRestoreInternetConnection: () =>
              context.read<OrdersCubit>().getOrders(),
          child: RefreshIndicator(
            onRefresh: () => context.read<OrdersCubit>().getOrders(),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15.toW,
                      vertical: 10.toH,
                    ),
                    child: CustomFormField(
                      prefixIcon: const Icon(Icons.search),
                      onChanged: (value) {
                        context.read<OrdersCubit>().updateSearchQuery(value);
                      },
                      hint: context.l10n.search_text('Orders'),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: BlocBuilder<OrdersCubit, OrdersState>(
                    builder: (context, state) {
                      if (state.status == OrdersStatus.loading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state.status == OrdersStatus.success) {
                        if (state.orders.isEmpty) {
                          return Center(
                            child: Text(context.l10n.no_orders_found_text),
                          );
                        }
                        return ListView.builder(
                          reverse: true,
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: state.orders.length,
                          itemBuilder: (context, index) {
                            final order = state.orders[index];
                            return OrderCard(
                              orderNumber:
                                  '${context.l10n.order_number_text} : ${order.orderNumber}',
                              orderDate:
                                  '${context.l10n.order_date_text} : ${DateFormat('yyyy-MM-dd HH:mm').format(order.createdAt)}',
                              deliveredText: _getStatusText(
                                order.status,
                                context.l10n,
                              ),
                              deliveredColor: _getStatusColor(order.status),
                              onTap: () {
                                unawaited(
                                  navigateWithTransition<void>(
                                    type: TransitionType.fade,
                                    context,
                                    OrderDetailsView(orderId: order.id),
                                  ),
                                );
                              },
                              type:
                                  '${context.l10n.order_type_label_text} : ${_getOrderTypeText(order.type, context.l10n)}',
                            );
                          },
                        );
                      } else if (state.status == OrdersStatus.failure) {
                        return Center(child: Text(state.errorMessage ?? ''));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
                SliverPadding(padding: EdgeInsets.only(bottom: 20.toH)),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  String _getStatusText(String status, AppLocalizations localizations) {
    switch (status.toLowerCase()) {
      case 'pending':
        return localizations.pending_text;
      case 'completed':
        return localizations.delivered_text;
      case 'cancelled':
        return localizations.canceled_text;
      case 'processing':
        return localizations.shipped_text;

      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.amber;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      case 'processing':
        return Colors.blue;
      case 'shipped':
        return Colors.blueAccent;
      default:
        return Colors.grey;
    }
  }

  String _getOrderTypeText(String type, AppLocalizations localizations) {
    switch (type.toLowerCase()) {
      case 'retail':
        return localizations.retail_text;
      case 'wholesale':
        return localizations.wholesale_text;
      default:
        return type;
    }
  }
}

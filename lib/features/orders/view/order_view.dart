import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:intl/intl.dart';

import '../../../core/service/service_locator.dart';
import '../../../core/utils/navigation_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../l10n/app_localizations.dart';
import '../view_model/orders_cubit/orders_cubit.dart';
import '../view_model/orders_cubit/orders_state.dart';
import 'widgets/order_card.dart';
import 'widgets/order_details_view.dart';

class OrderView extends StatelessWidget {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => getIt<OrdersCubit>()..getOrders(),
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(localizations.orders_text)),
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
                      child: TextField(
                        onTapOutside: (event) {
                          FocusScope.of(context).unfocus();
                        },
                        onChanged: (value) {
                          context.read<OrdersCubit>().updateSearchQuery(value);
                        },
                        decoration: InputDecoration(
                          hintText: localizations.search_text('Orders'),
                          hintStyle: theme.textTheme.bodyLarge,
                          prefixIcon: Icon(Icons.search, size: 25.toW),
                          filled: true,
                          contentPadding: EdgeInsetsDirectional.symmetric(
                            horizontal: 25.toW,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.toR),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: BlocBuilder<OrdersCubit, OrdersState>(
                      builder: (context, state) {
                        if (state is OrdersLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state is OrdersSuccess) {
                          if (state.orders.isEmpty) {
                            return const Center(child: Text('No orders found'));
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
                                    '${localizations.order_number_text} : ${order.orderNumber}',
                                orderDate:
                                    '${localizations.order_date_text} : ${DateFormat('yyyy-MM-dd HH:mm').format(order.createdAt)}',
                                deliveredText: _getStatusText(
                                  order.status,
                                  localizations,
                                ),
                                deliveredColor: _getStatusColor(order.status),
                                onTap: () {
                                  navigateWithTransition(
                                    type: TransitionType.fade,
                                    context,
                                    OrderDetailsView(orderId: order.id),
                                  );
                                },
                                type:
                                    'نوع الطلب : ${_getOrderTypeText(order.type, localizations)}',
                              );
                            },
                          );
                        } else if (state is OrdersError) {
                          return Center(child: Text(state.message));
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
  }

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

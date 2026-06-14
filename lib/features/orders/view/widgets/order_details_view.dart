import 'dart:async';

import 'package:bynona/core/di/locator.dart';
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/divider.dart';
import 'package:bynona/features/orders/view_model/order_details_cubit/order_details_cubit.dart';
import 'package:bynona/features/orders/view_model/order_details_cubit/order_details_state.dart';
import 'package:bynona/l10n/app_localizations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:intl/intl.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({required this.orderId, super.key});

  final int orderId;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) {
      final cubit = getIt<OrderDetailsCubit>();
      unawaited(cubit.getOrderDetails(orderId));
      return cubit;
    },
    child: Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.order_details_text),
        centerTitle: true,
      ),
      body: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
        builder: (context, state) {
          if (state.status == OrderDetailsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == OrderDetailsStatus.success &&
              state.orderDetails != null) {
            final order = state.orderDetails!.order;
            final products = state.orderDetails!.product;
            // Calculate subtotal from products list to ensure consistency with backend's logic for individual items
            final computedSubtotal = products.fold<double>(
              0.0,
              (sum, product) => sum + product.total,
            );

            return InternetStateManager(
              onRestoreInternetConnection: () =>
                  context.read<OrderDetailsCubit>().getOrderDetails(orderId),
              noInternetScreen: const NoInternetScreen(),
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    left: 8.toW,
                    right: 8.toW,
                    top: 10.toH,
                    bottom: 25.toH,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ListView.builder(
                        itemCount: products.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return Card(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.toW,
                                vertical: 12.toH,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8.toR),
                                    child: CachedNetworkImage(
                                      imageUrl: product.image,
                                      width: 80.toW,
                                      height: 100.toH,
                                      memCacheHeight: 100,
                                      memCacheWidth: 80,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(width: 12.toW),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.productName,
                                          style: context
                                              .theme
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(height: 4.toH),
                                        Text(
                                          '${context.l10n.order_number_text}: ${order.orderNumber}',
                                          style: context
                                              .theme
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(color: Colors.grey),
                                        ),
                                        Text(
                                          '${context.l10n.order_date_text}: ${DateFormat('yyyy-MM-dd').format(order.createdAt)}',
                                          style: context
                                              .theme
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(color: Colors.grey),
                                        ),
                                        SizedBox(height: 8.toH),
                                        if (product.attributes != null &&
                                            product.attributes!.isNotEmpty)
                                          Wrap(
                                            spacing: 8.toW,
                                            runSpacing: 4.toH,
                                            children: product
                                                .attributes!
                                                .entries
                                                .map(
                                                  (entry) => Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          horizontal: 6.toW,
                                                          vertical: 2.toH,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: context
                                                          .theme
                                                          .primaryColor
                                                          .withAlpha(
                                                            (0.1 * 255).toInt(),
                                                          ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4.toR,
                                                          ),
                                                    ),
                                                    child: Text(
                                                      '${entry.key}: ${entry.value ?? ""}',
                                                      style: context
                                                          .theme
                                                          .textTheme
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color: context
                                                                .theme
                                                                .primaryColor,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                    ),
                                                  ),
                                                )
                                                .toList(),
                                          ),
                                        if (product.attributes != null &&
                                            product.attributes!.isNotEmpty)
                                          SizedBox(height: 8.toH),
                                        Text(
                                          '${context.l10n.quantity_text}: ${product.quantity}',
                                          style:
                                              context.theme.textTheme.bodySmall,
                                        ),
                                        Text(
                                          '${context.l10n.unit_price_text}: ${product.price} ${context.l10n.currency_text}',
                                          style:
                                              context.theme.textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.toW,
                          vertical: 8.0.toH,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.shipping_address_text,
                              style: context.theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8.toH),
                            _buildInfoRow(
                              context.l10n.recipient_name_text,
                              order.userName,
                              context.theme,
                            ),
                            _buildInfoRow(
                              context.l10n.address_text,
                              order.userAddress,
                              context.theme,
                            ),
                            _buildInfoRow(
                              context.l10n.phone_text,
                              order.userPhone.startsWith('+20')
                                  ? order.userPhone.replaceFirst('+2', '')
                                  : order.userPhone,
                              context.theme,
                            ),
                            const CustomDivier(),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.toW),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.price_summary_text,
                              style: context.theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 12.toH),
                            _buildPriceRow(
                              subtotal: computedSubtotal,
                              shipping: double.parse(order.shipping),
                              theme: context.theme,
                              localizations: context.l10n,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          } else if (state.status == OrderDetailsStatus.failure) {
            return Center(child: Text(state.errorMessage ?? ''));
          }
          return const SizedBox.shrink();
        },
      ),
    ),
  );

  Widget _buildInfoRow(String label, String value, ThemeData theme) => Padding(
    padding: EdgeInsets.only(bottom: 8.toH),
    child: Row(
      // crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ',
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
        ),
        Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
      ],
    ),
  );

  Widget _buildPriceRow({
    required double subtotal,
    required double shipping,
    required ThemeData theme,
    required AppLocalizations localizations,
  }) => Column(
    children: [
      _buildPriceItem(
        label: localizations.subtotal_text,
        value: subtotal,
        theme: theme,
        localizations: localizations,
      ),
      _buildPriceItem(
        label: localizations.shipping_text,
        value: shipping,
        theme: theme,
        localizations: localizations,
      ),
      SizedBox(height: 8.toH),
      const CustomDivier(),
      SizedBox(height: 8.toH),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            localizations.total_text,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.primaryColor,
            ),
          ),
          Text(
            '${subtotal + shipping} ${localizations.currency_text}',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.primaryColor,
            ),
          ),
        ],
      ),
    ],
  );

  Widget _buildPriceItem({
    required String label,
    required double value,
    required ThemeData theme,
    required AppLocalizations localizations,
  }) => Padding(
    padding: EdgeInsets.only(bottom: 8.toH),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
        ),
        Text(
          '$value ${localizations.currency_text}',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

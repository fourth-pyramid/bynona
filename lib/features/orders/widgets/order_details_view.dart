import 'package:flutter/material.dart';

import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/divider.dart';
import '../../../l10n/app_localizations.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({
    required this.orderNumber,
    required this.orderDate,
    required this.statusText,
    required this.statusColor,
    required this.productName,
    required this.productImage,
    required this.quantity,
    required this.unitPrice,
    required this.recipientName,
    required this.address,
    required this.phone,
    super.key,
  });

  final String orderNumber;
  final String orderDate;
  final String statusText;
  final Color statusColor;
  final String productName;
  final String productImage;
  final int quantity;
  final double unitPrice;
  final String recipientName;
  final String address;
  final String phone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    final subtotal = quantity * unitPrice;
    const shippingCost = 50.0;
    final total = subtotal + shippingCost;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.order_details_text),
        centerTitle: true,
      ),
      body: SafeArea(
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
                itemCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => Card(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.toH),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8.toR),
                              child: Image.network(
                                productImage,
                                width: 80.toW,
                                height: 100.toH,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 12.toW),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    productName,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: 4.toH),
                                  Text(
                                    '${localizations.order_number_text}: $orderNumber',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    '${localizations.order_date_text}: $orderDate',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 8.toH),
                                  Text(
                                    '${localizations.quantity_text}: $quantity',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                  Text(
                                    '${localizations.unit_price_text}: $unitPrice',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 8.0.toH),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Shipping Address Section
                    Text(
                      localizations.shipping_address_text,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.toH),
                    _buildInfoRow(
                      localizations.recipient_name_text,
                      recipientName,
                      theme,
                    ),
                    _buildInfoRow(localizations.address_text, address, theme),
                    _buildInfoRow(localizations.phone_text, phone, theme),
                    const CustomDivier(),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Price Summary Section
                  Text(
                    localizations.price_summary_text,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12.toH),
                  _buildPriceRow(localizations.subtotal_text, subtotal, theme),
                  _buildPriceRow(
                    localizations.shipping_text,
                    shippingCost,
                    theme,
                  ),
                  const CustomDivier(),
                ],
              ),

              // Total
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    localizations.total_text,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '$total ${localizations.currency_text}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.primaryColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, ThemeData theme) => Padding(
    padding: EdgeInsets.only(bottom: 8.toH),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ',
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
        ),
        Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
      ],
    ),
  );

  Widget _buildPriceRow(String label, double value, ThemeData theme) => Padding(
    padding: EdgeInsets.only(bottom: 8.toH),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
        ),
        Text('$value', style: theme.textTheme.bodyMedium),
      ],
    ),
  );
}

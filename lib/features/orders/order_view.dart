import 'package:flutter/material.dart';

import '../../core/utils/navigation_helper.dart';
import '../../core/utils/responsive_helper.dart';
import '../../l10n/app_localizations.dart';
import 'widgets/order_card.dart';
import 'widgets/order_details_view.dart';

class OrderView extends StatelessWidget {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(localizations.orders_text)),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 15.toW,
                vertical: 10.toH,
              ),
              child: TextField(
                onTapOutside: (event) {
                  FocusScope.of(context).unfocus();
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
            OrderCard(
              orderNumber: ' ${localizations.order_number_text} : ORD-2024-001',
              orderDate: ' ${localizations.order_date_text} : 15 ديسمبر 2025',
              deliveredText: localizations.delivered_text,
              deliveredColor: Colors.green,
              onTap: () {
                navigateWithTransition(
                  type: TransitionType.fade,
                  context,
                  OrderDetailsView(
                    orderNumber: 'ORD-2024-001',
                    orderDate: '15 ديسمبر 2025',
                    statusText: localizations.delivered_text,
                    statusColor: Colors.green,
                    productName: 'iPhone 15 Pro Max',
                    productImage:
                        'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/MQD83?wid=1144&hei=1144&fmt=jpeg&qlt=90&.v=1660803972361',
                    quantity: 2,
                    unitPrice: 500,
                    recipientName: 'اسم العميل',
                    address: 'اسم الشارع،اسم المدينة',
                    phone: '00000000000',
                  ),
                );
              },
            ),

            OrderCard(
              orderNumber: ' ${localizations.order_number_text} : ORD-2024-002',
              orderDate: ' ${localizations.order_date_text} : 14 ديسمبر 2025',
              deliveredText: localizations.pending_text,
              deliveredColor: Colors.amber,
              onTap: () {
                navigateWithTransition(
                  context,
                  OrderDetailsView(
                    orderNumber: 'ORD-2024-002',
                    orderDate: '14 ديسمبر 2025',
                    statusText: localizations.pending_text,
                    statusColor: Colors.amber,
                    productName: 'Samsung Galaxy S24 Ultra',
                    productImage:
                        'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/MQD83?wid=1144&hei=1144&fmt=jpeg&qlt=90&.v=1660803972361',
                    quantity: 1,
                    unitPrice: 800,
                    recipientName: 'اسم العميل',
                    address: 'اسم الشارع،اسم المدينة',
                    phone: '00000000000',
                  ),
                  type: TransitionType.fade,
                );
              },
            ),

            OrderCard(
              orderNumber: ' ${localizations.order_number_text} : ORD-2024-003',
              orderDate: ' ${localizations.order_date_text} : 13 ديسمبر 2025',
              deliveredText: localizations.shipped_text,
              deliveredColor: Colors.blueAccent,
              onTap: () {
                navigateWithTransition(
                  context,
                  OrderDetailsView(
                    orderNumber: 'ORD-2024-003',
                    orderDate: '13 ديسمبر 2025',
                    statusText: localizations.shipped_text,
                    statusColor: Colors.blueAccent,
                    productName: 'AirPods Pro 2',
                    productImage:
                        'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/MQD83?wid=1144&hei=1144&fmt=jpeg&qlt=90&.v=1660803972361',
                    quantity: 3,
                    unitPrice: 250,
                    recipientName: 'اسم العميل',
                    address: 'اسم الشارع،اسم المدينة',
                    phone: '00000000000',
                  ),
                  type: TransitionType.fade,
                );
              },
            ),

            OrderCard(
              orderNumber: ' ${localizations.order_number_text} : ORD-2024-004',
              orderDate: ' ${localizations.order_date_text} : 12 ديسمبر 2025',
              deliveredText: localizations.canceled_text,
              deliveredColor: Colors.red,
              onTap: () {
                navigateWithTransition(
                  context,
                  OrderDetailsView(
                    orderNumber: 'ORD-2024-004',
                    orderDate: '12 ديسمبر 2025',
                    statusText: localizations.canceled_text,
                    statusColor: Colors.red,
                    productName: 'MacBook Pro 14"',
                    productImage:
                        'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/MQD83?wid=1144&hei=1144&fmt=jpeg&qlt=90&.v=1660803972361',
                    quantity: 1,
                    unitPrice: 2000,
                    recipientName: 'اسم العميل',
                    address: 'اسم الشارع،اسم المدينة',
                    phone: '00000000000',
                  ),
                  type: TransitionType.fade,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    required this.type,
    required this.orderNumber,
    required this.orderDate,
    required this.deliveredText,
    required this.deliveredColor,
    this.onTap,
    super.key,
  });

  final String orderNumber;
  final String orderDate;
  final String type;
  final String deliveredText;
  final Color deliveredColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.symmetric(vertical: 5.toH, horizontal: 12.toW),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.toR),
        onTap: onTap,
        child: SizedBox(
          width: double.infinity,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 16.toW,
                  end: 10.toW,
                  top: 37.toH,
                  bottom: 16.toH,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      orderNumber,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.toH),
                    Text(orderDate, style: theme.textTheme.bodyMedium),
                    SizedBox(height: 8.toH),
                    Text(type, style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),

              Align(
                alignment: AlignmentDirectional.topEnd,
                child: Container(
                  height: 30.toH,
                  width: 100.toW,
                  decoration: BoxDecoration(
                    color: deliveredColor,
                    borderRadius: BorderRadiusDirectional.only(
                      bottomStart: Radius.circular(12.toR),
                      topEnd: Radius.circular(12.toR),
                    ),
                  ),
                  child: Center(
                    child: Text(deliveredText, style: const TextStyle()),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

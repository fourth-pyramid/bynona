import 'package:flutter/material.dart';
import '../../../core/utils/responsive_helper.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    required this.orderNumber,
    required this.orderDate,
    required this.deliveredText,
    required this.deliveredColor,
    this.onTap,
    super.key,
  });

  final String orderNumber;
  final String orderDate;
  final String deliveredText;
  final Color deliveredColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.symmetric(vertical: 5.toH, horizontal: 12.toW),
    child: InkWell(
      borderRadius: BorderRadius.circular(12.toR),
      onTap: onTap,
      child: SizedBox(
        width: double.infinity,
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 10.toW,
                vertical: 35.toH,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(orderNumber),
                  SizedBox(height: 8.toH),
                  Text(orderDate),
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

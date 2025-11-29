import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';

class ProductItemWidget extends StatefulWidget {
  const ProductItemWidget({
    required this.name,
    required this.specs,
    required this.image,
    required this.price,
    super.key,
  });
  final String name;
  final String specs;
  final String image;
  final int price;

  @override
  State<ProductItemWidget> createState() => _ProductItemWidgetState();
}

class _ProductItemWidgetState extends State<ProductItemWidget> {
  int count = 0;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: const BoxDecoration(color: Colors.white),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            widget.image,
            width: 118,
            height: 176,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 70),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.name,
              style: AppTextStyles().titleMedium.copyWith(color: Colors.black),
            ),

            const SizedBox(height: 8),

            Text(widget.specs, style: AppTextStyles().bodySmall.copyWith()),

            const SizedBox(height: 12),

            Container(
              height: 36,
              width: 115,
              //  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
               // mainAxisSize: MainAxisSize.min,
                children: [
                  // ناقص
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      setState(() => count++);
                    },
                  ),

                  // العدد
                  Text(
                    "$count",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // زرار -
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () {
                      if (count > 0) {
                        setState(() => count--);
                      }
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "${widget.price} جنية مصري",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.amber,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

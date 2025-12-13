import 'package:flutter/material.dart';

import '../../../core/utils/responsive_helper.dart';

class CartItem extends StatefulWidget {
  const CartItem({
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
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 6.0.toW,
        vertical: 10.toH,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18.0),
            child: Image.asset(
              widget.image,
              height: 180.toH,
              width: 120.toW,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 15.toW),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.name, style: theme.textTheme.titleMedium),

              Padding(
                padding: EdgeInsetsDirectional.symmetric(vertical: 6.0.toH),
                child: Text(widget.specs, style: theme.textTheme.bodySmall),
              ),

              Container(
                height: 45.toH,
                width: 120.toW,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.toR),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {
                        setState(() => count++);
                      },
                    ),

                    Text(count.toString(), style: theme.textTheme.bodyMedium),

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

              Padding(
                padding: EdgeInsetsDirectional.only(top: 8.0.toH),
                child: Text(
                  '${widget.price} جنية',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

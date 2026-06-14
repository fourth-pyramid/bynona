import 'dart:async';

import 'package:bynona/core/models/offer.dart';
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/features/cart/viewmodels/cart_cubit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartItemWidget extends StatefulWidget {
  const CartItemWidget({
    required this.name,
    required this.specs,
    required this.image,
    required this.price,
    required this.quantity,
    required this.cartItemId,
    required this.minQuantity,
    required this.stock,
    this.offers,
    this.attributes,
    super.key,
  });
  final String name;
  final String specs;
  final String image;
  final double price; // This is the line total from API or unit price?
  // Based on previous edit, it's lineTotal ?? unitPrice.
  // Let's treat it as the unit price for calculations if quantity > 1.
  // Actually, CartItemsList passes item.lineTotal ?? item.price.
  final int quantity;
  final int cartItemId;
  final int minQuantity;
  final int stock;
  final List<Offer>? offers;
  final Map<String, String>? attributes;

  @override
  State<CartItemWidget> createState() => _CartItemWidgetState();
}

class _CartItemWidgetState extends State<CartItemWidget> {
  late ValueNotifier<int> _quantityNotifier;
  late double _unitPrice;

  @override
  void initState() {
    super.initState();
    _quantityNotifier = ValueNotifier(widget.quantity);
    _unitPrice = _calculateUnitPrice();
  }

  @override
  void didUpdateWidget(covariant CartItemWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.quantity != widget.quantity) {
      _quantityNotifier.value = widget.quantity;
    }
    _unitPrice = _calculateUnitPrice();
  }

  double _calculateUnitPrice() {
    if (widget.offers != null && widget.offers!.isNotEmpty) {
      final discountPercentage = widget.offers!.first.discountPrice;
      return widget.price * (1 - (discountPercentage / 100));
    }
    return widget.price;
  }

  @override
  void dispose() {
    _quantityNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String? formattedAttributes;
    if (widget.attributes != null && widget.attributes!.isNotEmpty) {
      formattedAttributes = widget.attributes!.entries
          .map((e) => '${e.key}: ${e.value}')
          .join(', ');
    }

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 6.0.toW,
        vertical: 10.toH,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18.0),
                child: CachedNetworkImage(
                  height: 180.toH,
                  width: 120.toW,
                  fit: BoxFit.cover,
                  imageUrl: widget.image,
                  memCacheHeight: 180,
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
              if (widget.offers != null && widget.offers!.isNotEmpty)
                PositionedDirectional(
                  top: 0,
                  end: 0,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.toW,
                      vertical: 4.toH,
                    ),
                    decoration: BoxDecoration(
                      color: context.theme.primaryColor,
                      borderRadius: const BorderRadiusDirectional.only(
                        topEnd: Radius.circular(18.0),
                        bottomStart: Radius.circular(12.0),
                      ),
                    ),
                    child: Text(
                      '${widget.offers!.first.discountPrice.toInt()}%-',
                      style: context.theme.textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: 15.toW),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.theme.textTheme.titleMedium,
                ),

                if (formattedAttributes != null)
                  Padding(
                    padding: EdgeInsetsDirectional.only(top: 4.0.toH),
                    child: Text(
                      formattedAttributes,
                      style: context.theme.textTheme.bodySmall?.copyWith(
                        color: context.theme.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                Padding(
                  padding: EdgeInsetsDirectional.symmetric(vertical: 6.0.toH),
                  child: Text(
                    widget.specs,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.theme.textTheme.bodySmall,
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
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
                          ValueListenableBuilder<int>(
                            valueListenable: _quantityNotifier,
                            builder: (context, q, _) => IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: q >= widget.stock
                                  ? null
                                  : () {
                                      final newQ = q + 1;
                                      _quantityNotifier.value = newQ;
                                      unawaited(
                                        context.read<CartCubit>().updateQuantity(
                                          cartItemId: widget.cartItemId,
                                          quantity: newQ,
                                        ),
                                      );
                                    },
                            ),
                          ),
                          ValueListenableBuilder<int>(
                            valueListenable: _quantityNotifier,
                            builder: (context, q, _) => Text(
                              q.toString(),
                              style: context.theme.textTheme.bodyMedium,
                            ),
                          ),
                          ValueListenableBuilder<int>(
                            valueListenable: _quantityNotifier,
                            builder: (context, q, _) => IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: q <= widget.minQuantity
                                  ? null
                                  : () {
                                      final newQ = q - 1;
                                      _quantityNotifier.value = newQ;
                                      unawaited(
                                        context.read<CartCubit>().updateQuantity(
                                          cartItemId: widget.cartItemId,
                                          quantity: newQ,
                                        ),
                                      );
                                    },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsetsDirectional.only(top: 8.0.toH),
                  child: Row(
                    children: [
                      Text(
                        '${context.l10n.piece_price_text}: ${_unitPrice.toStringAsFixed(2)} ${context.l10n.egp_text}',
                        style: context.theme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                      if (widget.offers != null &&
                          widget.offers!.isNotEmpty) ...[
                        SizedBox(width: 8.toW),
                        Text(
                          '${widget.price.toStringAsFixed(2)} ${context.l10n.egp_text}',
                          style: context.theme.textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                ValueListenableBuilder<int>(
                  valueListenable: _quantityNotifier,
                  builder: (context, q, _) => Text(
                    '${context.l10n.total_text}: ${(_unitPrice * q).toStringAsFixed(2)} ${context.l10n.egp_text}',
                    style: context.theme.textTheme.titleMedium?.copyWith(
                      color: context.theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

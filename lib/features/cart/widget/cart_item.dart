import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/offer.dart';
import '../cubit/cart_cubit.dart';

import '../../../core/utils/responsive_helper.dart';

class CartItemWidget extends StatelessWidget {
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
    super.key,
  });
  final String name;
  final String specs;
  final String image;
  final double price;
  final int quantity;
  final int cartItemId;
  final int minQuantity;
  final int stock;
  final List<Offer>? offers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 6.0.toW,
        vertical: 10.toH,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment
            .start, // Prevents vertical overflow from tall image
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18.0),
            child: CachedNetworkImage(
              height: 180.toH,
              width: 120.toW,
              fit: BoxFit.cover,
              imageUrl: image,
              placeholder: (context, url) =>
                  const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
          ),
          SizedBox(width: 15.toW),
          Expanded(
            // Allow the text column to take available space but not overflow
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Product name - truncated if too long
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),

                Padding(
                  padding: EdgeInsetsDirectional.symmetric(vertical: 6.0.toH),
                  child: Text(
                    specs,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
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
                        onPressed: quantity >= stock
                            ? null // Disable if at or above stock
                            : () {
                                context.read<CartCubit>().updateQuantity(
                                  cartItemId: cartItemId,
                                  quantity: quantity + 1,
                                );
                              },
                      ),
                      Text(
                        quantity.toString(),
                        style: theme.textTheme.bodyMedium,
                      ),
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: quantity <= minQuantity
                            ? null // Disable if at or below minQuantity
                            : () {
                                context.read<CartCubit>().updateQuantity(
                                  cartItemId: cartItemId,
                                  quantity: quantity - 1,
                                );
                              },
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: EdgeInsetsDirectional.only(top: 8.0.toH),
                  child: () {
                    // Check if there's an active offer
                    final hasOffer = offers != null && offers!.isNotEmpty;
                    final discountPercentage = hasOffer
                        ? offers!.first.discountPrice
                        : null;

                    if (hasOffer &&
                        discountPercentage != null &&
                        discountPercentage > 0) {
                      // Calculate discounted price from percentage
                      final discountedPrice =
                          price - (price * discountPercentage / 100);

                      // Show discounted price and original price with strikethrough
                      return Row(
                        children: [
                          Text(
                            '${discountedPrice.toStringAsFixed(2)} جنية',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8.toW),
                          Text(
                            '$price جنية',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                              decorationThickness: 1.2,
                              decorationColor: Colors.red,
                            ),
                          ),
                        ],
                      );
                    } else {
                      // Show regular price
                      return Text(
                        '$price جنية',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      );
                    }
                  }(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

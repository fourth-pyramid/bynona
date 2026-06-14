import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_button.dart';
import 'package:bynona/core/widgets/custom_faded_button.dart';
import 'package:bynona/features/cart/models/cart_response.dart';
import 'package:bynona/features/cart/views/widgets/cash_on_delivery.dart';
import 'package:flutter/material.dart';

class CartInformation extends StatelessWidget {
  const CartInformation({required this.cart, super.key, this.gnToHome});
  final VoidCallback? gnToHome;
  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final itemCount = cart.items.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );

    // Use total directly from backend response to respect offers/discounts
    final totalPrice = cart.total;
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.toW,
        vertical: 8.toH,
      ),
      height: 145.toH,
      width: double.infinity,
      // decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.order_value_text,
                style: context.theme.textTheme.titleMedium,
              ),
              const SizedBox(width: 6),
              Text(
                '${totalPrice.toStringAsFixed(2)}${context.l10n.currency_text} ',
                style: context.theme.textTheme.titleMedium,
              ),
              const Spacer(),
              Text(
                '($itemCount ${context.l10n.products_plural_text})',
                style: context.theme.textTheme.titleMedium,
              ),
            ],
          ),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(vertical: 6.toH),
            child: Text(
              context.l10n.delivery_charges_notice_text,
              style: context.theme.textTheme.bodyMedium,
            ),
          ),

          Padding(
            padding: EdgeInsetsDirectional.only(top: 8.toH),
            child: Row(
              children: [
                Flexible(
                  flex: 3,
                  child: CustomFadeButton(
                    text: context.l10n.continue_shopping_text,
                    onPressed: gnToHome ?? () {},
                  ),
                ),
                SizedBox(width: 6.toW),
                Flexible(
                  flex: 2,
                  child: CustomButton(
                    text: Text(context.l10n.checkout_text),
                    onPressed: () {
                      unawaited(
                        navigateWithTransition<void>(
                          context,
                          CashOnDelivery(
                            totalPrice: totalPrice.toStringAsFixed(2),
                          ),
                          type: TransitionType.fade,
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
    );
  }
}

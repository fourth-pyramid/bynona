import 'package:flutter/material.dart';

import '../../../../core/utils/navigation_helper.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_faded_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/cart_response.dart';
import 'cash_on_delivery.dart';

class CartInformation extends StatelessWidget {
  const CartInformation({required this.cart, super.key, this.gnToHome});
  final VoidCallback? gnToHome;
  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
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
                localizations.order_value_text,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(width: 6),
              Text(
                '${totalPrice.toStringAsFixed(2)}${localizations.currency_text} ',
                style: theme.textTheme.titleMedium,
              ),
              const Spacer(),
              Text(
                '($itemCount ${localizations.products_plural_text})',
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(vertical: 6.toH),
            child: Text(
              localizations.delivery_charges_notice_text,
              style: theme.textTheme.bodyMedium,
            ),
          ),

          Padding(
            padding: EdgeInsetsDirectional.only(top: 8.toH),
            child: Row(
              children: [
                Flexible(
                  flex: 3,
                  child: CustomFadeButton(
                    text: localizations.continue_shopping_text,
                    onPressed: gnToHome ?? () {},
                  ),
                ),
                SizedBox(width: 6.toW),
                Flexible(
                  flex: 2,
                  child: CustomButton(
                    text: Text(localizations.checkout_text),
                    onPressed: () {
                      navigateWithTransition(
                        context,
                        CashOnDelivery(
                          totalPrice: totalPrice.toStringAsFixed(2),
                        ),
                        type: TransitionType.fade,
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

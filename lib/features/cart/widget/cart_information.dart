import 'package:flutter/material.dart';

import '../../../core/models/cart_response.dart';
import '../../../core/utils/navigation_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_faded_button.dart';
import 'cash_on_delevry.dart';
import '../../../l10n/app_localizations.dart';

class CartInformation extends StatelessWidget {
  const CartInformation({required this.cart, super.key, this.gnToHome});
  final VoidCallback? gnToHome;
  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    final itemCount = cart.items.length;

    // Calculate total from items instead of using cart.total
    // Apply percentage discount if available
    final totalPrice = cart.items.fold<double>(0.0, (sum, item) {
      final itemPrice = double.tryParse(item.price) ?? 0.0;
      final hasOffer = item.offers != null && item.offers!.isNotEmpty;
      final discountPercentage = hasOffer
          ? item.offers!.first.discountPrice
          : null;

      // Calculate price after discount if available
      final priceToUse =
          (hasOffer && discountPercentage != null && discountPercentage > 0)
          ? itemPrice - (itemPrice * discountPercentage / 100)
          : itemPrice;

      return sum + (priceToUse * item.quantity);
    });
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
                        CashOnDelevry(
                          totalPrice: totalPrice.toStringAsFixed(2),
                        ),
                        type: TransitionType.fade,
                      );
                      // showCustomModalBottomSheet(
                      //   context: context,
                      //   builder: (context) => Padding(
                      //     padding: EdgeInsetsDirectional.symmetric(
                      //       horizontal: 10.toW,
                      //     ),
                      //     child: Column(
                      //       mainAxisSize: MainAxisSize.min,
                      //       crossAxisAlignment: CrossAxisAlignment.start,
                      //       children: [
                      //         Text(
                      //           'الدفع ب',
                      //           style: theme.textTheme.titleLarge,
                      //         ),
                      //         SizedBox(height: 8.toH),

                      //         ListTile(
                      //           leading: Image.asset(
                      //             'assets/images/visa.png',
                      //             height: 35.toH,
                      //             width: 35.toW,
                      //             cacheHeight: 35,
                      //             color: theme.colorScheme.onSurface,
                      //           ),
                      //           title: const Text('6587************'),

                      //           onTap: () {},
                      //         ),
                      //         Divider(color: theme.colorScheme.onSurface),
                      //         ListTile(
                      //           leading: Image.asset(
                      //             'assets/images/wallet.png',
                      //             width: 25.toW,
                      //             height: 25.toH,
                      //             color: theme.colorScheme.onSurface,
                      //           ),
                      //           title: const Text('الدفع عند الوصول'),
                      //           onTap: () {},
                      //         ),
                      //         Padding(
                      //           padding: EdgeInsetsDirectional.symmetric(
                      //             vertical: 12.toH,
                      //           ),
                      //           child: CustomButton(
                      //             text: const Text('ادفع'),
                      //             onPressed: () {
                      //               // navigateWithTransition(
                      //               //   context,
                      //               //   const PaymentView(),
                      //               //   type: TransitionType.fade,
                      //               // );
                      //             },
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // );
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

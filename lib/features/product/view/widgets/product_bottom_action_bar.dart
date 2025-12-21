import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/models/cart_response.dart';
import '../../../../core/service/auth_service.dart';
import '../../../../core/service/service_locator.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/show_login_dialog.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart/cubit/cart_cubit.dart';
import '../../model/product_details_response.dart';
import 'quantity_selector.dart';

class ProductBottomActionBar extends StatefulWidget {
  const ProductBottomActionBar({
    required this.product,
    required this.selectedQuantity,
    required this.onQuantityChanged,
    super.key,
  });

  final ProductDetail product;
  final int selectedQuantity;
  final ValueChanged<int> onQuantityChanged;

  @override
  State<ProductBottomActionBar> createState() => _ProductBottomActionBarState();
}

class _ProductBottomActionBarState extends State<ProductBottomActionBar>
    with TickerProviderStateMixin {
  bool showQuantitySelector = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    final int minQty = widget.product.minQuantity;
    final int effectiveQuantity = widget.selectedQuantity < minQty
        ? minQty
        : widget.selectedQuantity;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(left: 16.toW, right: 16.toW, bottom: 10.toH),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// ================= Animated Quantity Selector =================
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.15),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: showQuantitySelector
                    ? Column(
                        key: const ValueKey('quantity_selector'),
                        children: [
                          QuantitySelector(
                            selectedQuantity: effectiveQuantity,
                            minQuantity: minQty,
                            maxQuantity: widget.product.stock,
                            onQuantityChanged: widget.onQuantityChanged,
                          ),
                          SizedBox(height: 12.toH),
                        ],
                      )
                    : const SizedBox(key: ValueKey('empty')),
              ),
            ),

            /// ================= Buttons Row =================
            Row(
              children: [
                /// Add To Cart Button
                Expanded(
                  child: BlocBuilder<CartCubit, CartState>(
                    bloc: getIt<CartCubit>(),
                    builder: (context, cartState) {
                      final bool isLoading = cartState is CartLoading;
                      Cart? cart;

                      if (cartState is CartLoaded) {
                        cart = cartState.cart;
                      } else if (cartState is CartSuccess) {
                        cart = cartState.cart;
                      }

                      final bool isInCart =
                          cart?.items.any(
                            (item) => item.id == widget.product.id,
                          ) ??
                          false;

                      return CustomButton(
                        isLoading: isLoading,
                        text: Text(
                          isInCart
                              ? localizations.product_added_text
                              : localizations.add_to_cart_text,
                        ),
                        backgroundColor: isInCart
                            ? Colors.grey
                            : theme.primaryColor,
                        onPressed: isInCart
                            ? null
                            : () {
                                if (getIt<AuthService>().isLoggedIn) {
                                  getIt<CartCubit>().addToCart(
                                    productId: widget.product.id,
                                    quantity: effectiveQuantity,
                                  );
                                } else {
                                  showLoginDialog(context);
                                }
                              },
                      );
                    },
                  ),
                ),

                const SizedBox(width: 6),

                /// Quantity Toggle Button
                GestureDetector(
                  onTap: () {
                    setState(() {
                      showQuantitySelector = !showQuantitySelector;
                    });
                  },
                  child: Container(
                    height: 52.toH,
                    padding: EdgeInsets.symmetric(horizontal: 12.toW),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.toR),
                      border: Border.all(color: theme.primaryColor),
                    ),
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Text(
                          '${localizations.quantity_text}: $effectiveQuantity',

                          key: ValueKey(showQuantitySelector),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

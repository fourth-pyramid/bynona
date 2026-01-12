import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cart/model/cart_response.dart';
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
    this.selectedVariant,
    super.key,
  });

  final ProductDetail product;
  final int selectedQuantity;
  final ValueChanged<int> onQuantityChanged;
  final ProductVariant? selectedVariant;

  @override
  State<ProductBottomActionBar> createState() => _ProductBottomActionBarState();
}

class _ProductBottomActionBarState extends State<ProductBottomActionBar>
    with TickerProviderStateMixin {
  final ValueNotifier<bool> _showQuantitySelectorNotifier = ValueNotifier<bool>(
    false,
  );

  @override
  void dispose() {
    _showQuantitySelectorNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    final int minQty =
        widget.selectedVariant?.minQuantity ?? widget.product.minQuantity;
    final int maxQty =
        widget.selectedVariant?.stock ?? widget.product.displayStock;

    // Use selectedQuantity directly since the controller handles capping correctly
    final int effectiveQuantity = widget.selectedQuantity;

    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: 16.toW,
          end: 16.toW,
          bottom: 10.toH,
        ),
        child: ValueListenableBuilder<bool>(
          valueListenable: _showQuantitySelectorNotifier,
          builder: (context, showQuantitySelector, _) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// ================= Animated Quantity Selector =================
              _AnimatedQuantitySelector(
                showQuantitySelector: showQuantitySelector,
                effectiveQuantity: effectiveQuantity,
                minQty: minQty,
                maxQty: maxQty,
                onQuantityChanged: widget.onQuantityChanged,
              ),

              /// ================= Buttons Row =================
              Row(
                children: [
                  /// Add To Cart Button
                  Expanded(
                    child: _AddToCartButton(
                      product: widget.product,
                      selectedVariant: widget.selectedVariant,
                      effectiveQuantity: effectiveQuantity,
                      localizations: localizations,
                      theme: theme,
                    ),
                  ),

                  const SizedBox(width: 6),

                  /// Quantity Toggle Button
                  _QuantityToggleButton(
                    showQuantitySelector: showQuantitySelector,
                    effectiveQuantity: effectiveQuantity,
                    localizations: localizations,
                    theme: theme,
                    onTap: () {
                      _showQuantitySelectorNotifier.value =
                          !_showQuantitySelectorNotifier.value;
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedQuantitySelector extends StatelessWidget {
  const _AnimatedQuantitySelector({
    required this.showQuantitySelector,
    required this.effectiveQuantity,
    required this.minQty,
    required this.maxQty,
    required this.onQuantityChanged,
  });

  final bool showQuantitySelector;
  final int effectiveQuantity;
  final int minQty;
  final int maxQty;
  final ValueChanged<int> onQuantityChanged;

  @override
  Widget build(BuildContext context) => AnimatedSize(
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
                  maxQuantity: maxQty,
                  onQuantityChanged: onQuantityChanged,
                ),
                SizedBox(height: 12.toH),
              ],
            )
          : const SizedBox(key: ValueKey('empty')),
    ),
  );
}

class _AddToCartButton extends StatelessWidget {
  const _AddToCartButton({
    required this.product,
    required this.selectedVariant,
    required this.effectiveQuantity,
    required this.localizations,
    required this.theme,
  });

  final ProductDetail product;
  final ProductVariant? selectedVariant;
  final int effectiveQuantity;
  final AppLocalizations localizations;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) => BlocBuilder<CartCubit, CartState>(
    bloc: getIt<CartCubit>(),
    builder: (context, cartState) {
      final bool isLoading = cartState is CartLoading;
      Cart? cart;

      if (cartState is CartLoaded) {
        cart = cartState.cart;
      } else if (cartState is CartSuccess) {
        cart = cartState.cart;
      }

      final int targetPropertyId = selectedVariant?.id ?? product.id;
      final bool isInCart =
          cart?.items.any((item) => item.id == targetPropertyId) ?? false;

      return CustomButton(
        isLoading: isLoading,
        text: Text(
          isInCart
              ? localizations.product_added_text
              : localizations.add_to_cart_text,
        ),
        backgroundColor: isInCart ? Colors.grey : theme.primaryColor,
        onPressed: isInCart
            ? null
            : () {
                if (getIt<AuthService>().isLoggedIn) {
                  getIt<CartCubit>().addToCart(
                    propertyId: selectedVariant?.id ?? product.id,
                    quantity: effectiveQuantity,
                  );
                } else {
                  showLoginDialog(context);
                }
              },
      );
    },
  );
}

class _QuantityToggleButton extends StatelessWidget {
  const _QuantityToggleButton({
    required this.showQuantitySelector,
    required this.effectiveQuantity,
    required this.localizations,
    required this.theme,
    required this.onTap,
  });

  final bool showQuantitySelector;
  final int effectiveQuantity;
  final AppLocalizations localizations;
  final ThemeData theme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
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
  );
}

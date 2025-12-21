import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/responsive_helper.dart';
import '../../l10n/app_localizations.dart';
import 'cubit/cart_cubit.dart';
import 'widget/cart_information.dart';
import 'widget/cart_items_list.dart';

class ProductsCart extends StatefulWidget {
  const ProductsCart({super.key, this.gnToHome});
  final VoidCallback? gnToHome;

  @override
  State<ProductsCart> createState() => _ProductsCartState();
}

class _ProductsCartState extends State<ProductsCart> {
  @override
  void initState() {
    super.initState();

    context.read<CartCubit>().getCart();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(localizations.shopping_cart_text)),
      body: InternetStateManager(
        onRestoreInternetConnection: () => context.read<CartCubit>().getCart(),
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final cart = state is CartLoaded
                ? state.cart
                : state is CartSuccess
                ? state.cart
                : null;

            if (cart == null || cart.items.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 64.toW,
                      color: theme.colorScheme.primary,
                    ),
                    SizedBox(height: 16.toH),
                    Text(
                      localizations.empty_cart_text,
                      style: theme.textTheme.titleMedium,
                    ),
                    SizedBox(height: 8.toH),
                    Text(
                      localizations.start_adding_products_text,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [
                Expanded(child: CartItemsList(items: cart.items)),
                CartInformation(cart: cart, gnToHome: widget.gnToHome),
              ],
            );
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

import '../../../core/enums/request_status.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../l10n/app_localizations.dart';
import '../viewmodels/cart_cubit.dart';
import 'widgets/cart_information.dart';
import 'widgets/cart_items_list.dart';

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
            if (state.status == RequestStatus.loading && state.cart == null) {
              return const Center(child: CircularProgressIndicator());
            }

            final cart = state.cart;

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
                Expanded(
                  child: BlocBuilder<CartCubit, CartState>(
                    buildWhen: (previous, current) {
                      final prevCart = previous.cart;
                      final currCart = current.cart;

                      if (prevCart == null || currCart == null) return true;

                      // Only rebuild list if items count or IDs changed
                      if (prevCart.items.length != currCart.items.length) {
                        return true;
                      }

                      for (int i = 0; i < prevCart.items.length; i++) {
                        if (prevCart.items[i].id != currCart.items[i].id) {
                          return true;
                        }
                      }

                      return false;
                    },
                    builder: (context, state) =>
                        CartItemsList(items: state.cart!.items),
                  ),
                ),
                BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) => CartInformation(
                    cart: state.cart!,
                    gnToHome: widget.gnToHome,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

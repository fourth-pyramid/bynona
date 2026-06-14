import 'dart:async';

import 'package:bynona/core/enums/request_status.dart';
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/features/cart/viewmodels/cart_cubit.dart';
import 'package:bynona/features/cart/views/widgets/cart_information.dart';
import 'package:bynona/features/cart/views/widgets/cart_items_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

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

    unawaited(context.read<CartCubit>().getCart());
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.shopping_cart_text)),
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
                    color: context.theme.colorScheme.primary,
                  ),
                  SizedBox(height: 16.toH),
                  Text(
                    context.l10n.empty_cart_text,
                    style: context.theme.textTheme.titleMedium,
                  ),
                  SizedBox(height: 8.toH),
                  Text(
                    context.l10n.start_adding_products_text,
                    textAlign: TextAlign.center,
                    style: context.theme.textTheme.bodyMedium,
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

                    for (var i = 0; i < prevCart.items.length; i++) {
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

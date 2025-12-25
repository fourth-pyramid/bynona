import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/cart_response.dart';
import '../../../core/utils/responsive_helper.dart';
import '../cubit/cart_cubit.dart';
import 'cart_item.dart';
import '../../../l10n/app_localizations.dart';

class CartItemsList extends StatelessWidget {
  const CartItemsList({required this.items, super.key});
  final List<CartItem> items;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(height: 6.toH),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Padding(
          padding: const EdgeInsetsDirectional.only(top: 4),
          child: Dismissible(
            key: Key(item.id.toString()),
            direction: DismissDirection.endToStart,
            background: Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
              child: Container(
                alignment: AlignmentDirectional.centerEnd,
                padding: EdgeInsetsDirectional.only(end: 15.toW),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.delete, color: Colors.white, size: 32.toW),
              ),
            ),
            confirmDismiss: (direction) async =>
                await showDialog<bool>(
                  context: context,
                  builder: (BuildContext context) => AlertDialog(
                    title: Text(localizations.delete_confirmation_title),
                    content: Text(
                      '${localizations.delete_confirmation_message_text} (${item.name}) ${localizations.from_cart_text}؟',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text(localizations.close_text),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.red,
                        ),
                        child: Text(localizations.delete_text),
                      ),
                    ],
                  ),
                ) ??
                false,
            onDismissed: (direction) {
              context.read<CartCubit>().removeItem(cartItemId: item.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '${localizations.removed_text} ${item.name} ${localizations.from_cart_text}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: CartItemWidget(
              name: item.name,
              specs: item.desc,
              image: item.imagePath,
              price: double.tryParse(item.price) ?? 0.0,
              quantity: item.quantity,
              cartItemId: item.id,
              minQuantity: item.minQuantity ?? 1,
              stock: item.stock ?? 999999,
              offers: item.offers,
              attributes: item.itemAttributes,
            ),
          ),
        );
      },
    );
  }
}

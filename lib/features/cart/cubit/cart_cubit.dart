import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/cart_response.dart';
import '../repo/cart_repo.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(this.cartRepo) : super(CartInitial());

  final CartRepo cartRepo;
  Cart? _currentCart;

  Future<void> getCart({bool silent = false}) async {
    if (!silent) {
      emit(CartLoading());
    }
    try {
      final response = await cartRepo.getCart();
      _currentCart = response.cart;
      emit(CartLoaded(_currentCart));
    } catch (e) {
      if (!silent) {
        emit(CartError(e.toString()));
      }
    }
  }

  Future<void> addToCart({
    required int propertyId,
    required int quantity,
  }) async {
    try {
      await cartRepo.addToCart(propertyId: propertyId, quantity: quantity);
      // Even if response contains cart, fetch fresh data to ensure consistency and full details
      await getCart();
      emit(CartSuccess(CartSuccessType.added, _currentCart));
    } catch (e) {
      emit(CartError(e.toString()));
      if (_currentCart != null) {
        emit(CartLoaded(_currentCart));
      }
    }
  }

  Future<void> updateQuantity({
    required int cartItemId,
    required int quantity,
  }) async {
    // Store current cart for rollback
    final previousCart = _currentCart;

    try {
      // Optimistically update UI
      if (_currentCart != null) {
        double newTotal = 0.0;
        final updatedItems = _currentCart!.items.map((item) {
          if (item.id == cartItemId) {
            final unitPrice = (double.tryParse(item.price) ?? 0.0);
            final newLineTotal = unitPrice * quantity;
            newTotal += newLineTotal;
            return item.copyWith(quantity: quantity, lineTotal: newLineTotal);
          }
          newTotal +=
              item.lineTotal ??
              ((double.tryParse(item.price) ?? 0.0) * item.quantity);
          return item;
        }).toList();

        _currentCart = _currentCart!.copyWith(
          items: updatedItems,
          total: newTotal,
        );
        emit(CartLoaded(_currentCart));
      }

      // Make API call
      await cartRepo.updateCartItem(cartItemId: cartItemId, quantity: quantity);

      // Fetch fresh data silent to ensure totals and line totals are correct without showing loader
      await getCart(silent: true);
      emit(CartSuccess(CartSuccessType.updated, _currentCart));
    } catch (e) {
      // Rollback on error
      _currentCart = previousCart;
      emit(CartError(e.toString()));
      if (_currentCart != null) {
        emit(CartLoaded(_currentCart));
      }
    }
  }

  Future<void> removeItem({required int cartItemId}) async {
    // Store current cart for rollback
    final previousCart = _currentCart;

    try {
      // Optimistically update UI
      if (_currentCart != null) {
        double newTotal = 0.0;
        final updatedItems = _currentCart!.items
            .where((item) => item.id != cartItemId)
            .map((item) {
              newTotal +=
                  item.lineTotal ??
                  ((double.tryParse(item.price) ?? 0.0) * item.quantity);
              return item;
            })
            .toList();

        if (updatedItems.isEmpty) {
          _currentCart = null;
        } else {
          _currentCart = _currentCart!.copyWith(
            items: updatedItems,
            total: newTotal,
          );
        }
        emit(CartLoaded(_currentCart));
      }

      // Make API call
      await cartRepo.removeFromCart(cartItemId: cartItemId);
      emit(CartSuccess(CartSuccessType.removed, _currentCart));
      emit(CartLoaded(_currentCart));
    } catch (e) {
      // Rollback on error
      _currentCart = previousCart;
      emit(CartError(e.toString()));
      if (_currentCart != null) {
        emit(CartLoaded(_currentCart));
      }
    }
  }

  void reset() {
    _currentCart = null;
    emit(CartInitial());
  }
}

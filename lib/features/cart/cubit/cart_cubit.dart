import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/cart_response.dart';
import '../repo/cart_repo.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(this.cartRepo) : super(CartInitial());

  final CartRepo cartRepo;
  Cart? _currentCart;

  // Debouncing for quantity updates
  final Map<int, Timer> _debounceTimers = {};
  final Map<int, int> _pendingQuantities = {};

  Future<void> getCart({bool silent = false}) async {
    if (!silent) {
      emit(CartLoading());
    }
    try {
      final response = await cartRepo.getCart();
      var newCart = response.cart;

      // Merge with pending quantities if any exist
      if (newCart != null && _pendingQuantities.isNotEmpty) {
        double newTotal = 0.0;
        final updatedItems = newCart.items.map((item) {
          if (_pendingQuantities.containsKey(item.id)) {
            final pendingQ = _pendingQuantities[item.id]!;
            final double basePrice = double.tryParse(item.price) ?? 0.0;
            double unitPrice = basePrice;
            if (item.offers != null && item.offers!.isNotEmpty) {
              final discountPercentage = item.offers!.first.discountPrice;
              unitPrice = basePrice * (1 - (discountPercentage / 100));
            }
            final newLineTotal = unitPrice * pendingQ;
            newTotal += newLineTotal;
            return item.copyWith(quantity: pendingQ, lineTotal: newLineTotal);
          }
          newTotal += item.lineTotal ?? 0.0;
          return item;
        }).toList();

        newCart = newCart.copyWith(items: updatedItems, total: newTotal);
      }

      _currentCart = newCart;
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
    // 1. Store the target quantity as pending
    _pendingQuantities[cartItemId] = quantity;

    // 2. Optimistic Update UI immediately
    if (_currentCart != null) {
      double newTotal = 0.0;
      final updatedItems = _currentCart!.items.map((item) {
        if (item.id == cartItemId) {
          final double basePrice = double.tryParse(item.price) ?? 0.0;
          double unitPrice = basePrice;
          if (item.offers != null && item.offers!.isNotEmpty) {
            final discountPercentage = item.offers!.first.discountPrice;
            unitPrice = basePrice * (1 - (discountPercentage / 100));
          }
          final newLineTotal = unitPrice * quantity;
          newTotal += newLineTotal;
          return item.copyWith(quantity: quantity, lineTotal: newLineTotal);
        }

        newTotal += item.lineTotal ?? 0.0;
        return item;
      }).toList();

      _currentCart = _currentCart!.copyWith(
        items: updatedItems,
        total: newTotal,
      );
      emit(CartLoaded(_currentCart));
    }

    // 3. Debounce the API call
    _debounceTimers[cartItemId]?.cancel();
    _debounceTimers[cartItemId] = Timer(
      const Duration(milliseconds: 500),
      () async {
        try {
          await cartRepo.updateCartItem(
            cartItemId: cartItemId,
            quantity: _pendingQuantities[cartItemId] ?? quantity,
          );

          // Remove from pending once synced
          _pendingQuantities.remove(cartItemId);
          _debounceTimers.remove(cartItemId);

          // Fetch fresh data silent to ensure full sync
          await getCart(silent: true);
          emit(CartSuccess(CartSuccessType.updated, _currentCart));
        } catch (e) {
          _pendingQuantities.remove(cartItemId);
          _debounceTimers.remove(cartItemId);
          // On error, we rely on getCart to eventually sync or user to retry
          // but for now, let's trigger a refresh to show reality
          await getCart(silent: true);
          emit(CartError(e.toString()));
        }
      },
    );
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
              if (item.lineTotal != null) {
                newTotal += item.lineTotal!;
              } else {
                final double basePrice = double.tryParse(item.price) ?? 0.0;
                double unitPrice = basePrice;
                if (item.offers != null && item.offers!.isNotEmpty) {
                  final discountPercentage = item.offers!.first.discountPrice;
                  unitPrice = basePrice * (1 - (discountPercentage / 100));
                }
                newTotal += unitPrice * item.quantity;
              }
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
    _pendingQuantities.clear();
    for (var timer in _debounceTimers.values) {
      timer.cancel();
    }
    _debounceTimers.clear();
    emit(CartInitial());
  }

  @override
  Future<void> close() {
    for (var timer in _debounceTimers.values) {
      timer.cancel();
    }
    return super.close();
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/cart_response.dart';
import '../repo/cart_repo.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(this.cartRepo) : super(CartInitial());

  final CartRepo cartRepo;
  Cart? _currentCart;

  Future<void> getCart() async {
    emit(CartLoading());
    try {
      final response = await cartRepo.getCart();
      _currentCart = response.cart;
      emit(CartLoaded(_currentCart));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    try {
      await cartRepo.addToCart(productId: productId, quantity: quantity);
      // Even if response contains cart, fetch fresh data to ensure consistency and full details
      await getCart();
      emit(CartSuccess('تم إضافة المنتج إلى السلة', _currentCart));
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
        final updatedItems = _currentCart!.items.map((item) {
          if (item.id == cartItemId) {
            return CartItem(
              id: item.id,
              name: item.name,
              desc: item.desc,
              price: item.price,
              imagePath: item.imagePath,
              imagesPath: item.imagesPath,
              quantity: quantity,
              minQuantity: item.minQuantity,
              stock: item.stock,
              createdAt: item.createdAt,
              updatedAt: item.updatedAt,
              brandId: item.brandId,
              brand: item.brand,
              categories: item.categories,
              offers: item.offers,
              properties: item.properties,
            );
          }
          return item;
        }).toList();

        _currentCart = Cart(
          id: _currentCart!.id,
          userId: _currentCart!.userId,
          status: _currentCart!.status,
          total: _currentCart!.total,
          type: _currentCart!.type,
          createdAt: _currentCart!.createdAt,
          updatedAt: _currentCart!.updatedAt,
          items: updatedItems,
        );
        emit(CartLoaded(_currentCart));
      }

      // Make API call (no need to emit again, optimistic update already done)
      await cartRepo.updateCartItem(cartItemId: cartItemId, quantity: quantity);
      // Update internal cart reference for consistency
      _currentCart = Cart(
        id: _currentCart!.id,
        userId: _currentCart!.userId,
        status: _currentCart!.status,
        total: _currentCart!.total,
        type: _currentCart!.type,
        createdAt: _currentCart!.createdAt,
        updatedAt: _currentCart!.updatedAt,
        items: _currentCart!.items,
      );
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
        final updatedItems = _currentCart!.items
            .where((item) => item.id != cartItemId)
            .toList();

        if (updatedItems.isEmpty) {
          _currentCart = null;
        } else {
          _currentCart = Cart(
            id: _currentCart!.id,
            userId: _currentCart!.userId,
            status: _currentCart!.status,
            total: _currentCart!.total,
            type: _currentCart!.type,
            createdAt: _currentCart!.createdAt,
            updatedAt: _currentCart!.updatedAt,
            items: updatedItems,
          );
        }
        emit(CartLoaded(_currentCart));
      }

      // Make API call
      await cartRepo.removeFromCart(cartItemId: cartItemId);
      emit(CartSuccess('تم إزالة المنتج من السلة', _currentCart));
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

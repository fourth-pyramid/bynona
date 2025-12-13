import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/connectivity_mixin.dart';
import '../../../core/networking/network_info.dart';
import '../repo/product_repo.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState>
    with ConnectivityMixin<ProductState> {
  ProductCubit({required this.repository, required this.networkInfo})
    : super(const ProductState()) {
    initConnectivityMonitoring();
  }

  final ProductRepo repository;
  @override
  final NetworkInfo networkInfo;

  int? _currentProductId;

  @override
  void refreshData() {
    if (_currentProductId != null) {
      fetchProduct(productId: _currentProductId!);
    }
  }

  Future<void> fetchProduct({required int productId}) async {
    _currentProductId = productId;

    emit(state.copyWith(status: ProductStatus.loading));

    try {
      final response = await repository.getProduct(productId: productId);

      emit(state.copyWith(status: ProductStatus.success, product: response));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      debugPrint(e.toString());
    }
  }

  @override
  Future<void> close() {
    disposeConnectivityMonitoring();
    return super.close();
  }
}

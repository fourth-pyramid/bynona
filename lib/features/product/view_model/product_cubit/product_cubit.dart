import 'dart:async';

import 'package:bynona/features/product/repo/product_repo.dart';
import 'package:bynona/features/product/view_model/product_cubit/product_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit({required this.repository}) : super(const ProductState());

  final ProductRepo repository;

  int? _currentProductId;

  void refreshData({bool showLoading = true}) {
    if (_currentProductId != null) {
      unawaited(fetchProduct(productId: _currentProductId!, showLoading: showLoading));
    }
  }

  Future<void> fetchProduct({
    required int productId,
    bool showLoading = true,
  }) async {
    _currentProductId = productId;

    if (showLoading) {
      emit(state.copyWith(status: ProductStatus.loading));
    }

    try {
      final response = await repository.getProduct(productId: productId);

      emit(state.copyWith(status: ProductStatus.success, product: response));
    } on Object catch (e) {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      debugPrint(e.toString());
    }
  }
}

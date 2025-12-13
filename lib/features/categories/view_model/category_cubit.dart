import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/connectivity_mixin.dart';
import '../../../core/networking/network_info.dart';
import '../repo/category_repo.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState>
    with ConnectivityMixin<CategoryState> {
  CategoryCubit({required this.repository, required this.networkInfo})
    : super(const CategoryState()) {
    initConnectivityMonitoring();
  }

  final CategoryRepo repository;
  @override
  final NetworkInfo networkInfo;

  @override
  void refreshData() => getCategories();

  Future<void> getCategories() async {
    emit(state.copyWith(status: CategoryStatus.loading));

    try {
      final categories = await repository.fetchCategories();

      emit(
        state.copyWith(status: CategoryStatus.success, categories: categories),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CategoryStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  @override
  Future<void> close() {
    disposeConnectivityMonitoring();
    return super.close();
  }
}

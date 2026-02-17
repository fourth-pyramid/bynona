import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../repositories/category_repo.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit({required this.repository}) : super(const CategoryState());

  final CategoryRepo repository;

  void refreshData() => getCategories();

  Future<void> getCategories() async {
    emit(state.copyWith(status: RequestStatus.loading));

    try {
      final categories = await repository.fetchCategories();

      emit(
        state.copyWith(status: RequestStatus.success, categories: categories),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: RequestStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}

import '../../../../core/models/product.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  SearchSuccess(this.products);
  final List<Product> products;
}

class SearchEmpty extends SearchState {}

class SearchFailure extends SearchState {
  SearchFailure(this.errorMessage);
  final String errorMessage;
}

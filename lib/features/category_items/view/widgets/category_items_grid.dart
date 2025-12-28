import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/navigation_helper.dart';
import '../../../../../../core/utils/widgets/vertical_products_grid.dart';

import '../../../product/model/product_summary.dart';
import '../../../product/view/product_details_view.dart';
import '../../model/category_items_response/category_product.dart';
import '../../view_model/category_items_cubit.dart';
import '../../view_model/category_items_state.dart';

class CategoryItemsGrid extends StatefulWidget {
  const CategoryItemsGrid({
    required this.state,
    required this.theme,
    this.scrollController,
    super.key,
  });

  final ThemeData theme;
  final ScrollController? scrollController;
  final CategoryItemsState state;

  @override
  State<CategoryItemsGrid> createState() => _CategoryItemsGridState();
}

class _CategoryItemsGridState extends State<CategoryItemsGrid> {
  ScrollController? _internalScrollController;
  ScrollController get _scrollController =>
      widget.scrollController ?? _internalScrollController!;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _internalScrollController?.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<CategoryItemsCubit>().loadMoreItems();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) => VerticalProductsGrid<CategoryProduct>(
    theme: widget.theme,
    products: widget.state.filteredProducts,
    isLoading: widget.state.status == CategoryItemsStatus.loading,
    isError: widget.state.status == CategoryItemsStatus.failure,
    errorMessage: widget.state.errorMessage,
    physics: const NeverScrollableScrollPhysics(),
    extractProductSummary: (product) => ProductSummary(
      id: product.id ?? 0,
      name: product.name ?? '',
      price: product.displayPrice,
      description: product.desc ?? '',
      imagePath: product.displayImage,
      offers:
          product.offers
              ?.map((o) => BaseOffer(discountPrice: o.discountPrice.toInt()))
              .toList() ??
          [],
    ),
    onProductTap: (product) {
      navigateWithTransition(
        context,
        ProductDetailsView(productId: product.id ?? 0),
      );
    },
  );
}

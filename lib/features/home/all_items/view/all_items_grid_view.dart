import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/navigation_helper.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/vertical_products_grid.dart';
import '../../../../core/utils/widgets/product_data_model.dart';
import '../../../product/view/product_details_view.dart';
import '../model/all_products_model.dart';
import '../view_model/all_products_cubit.dart';
import '../view_model/all_products_state.dart';

class AllItems extends StatefulWidget {
  const AllItems({
    required this.state,
    required this.theme,
    this.scrollController,
    super.key,
  });

  final ThemeData theme;
  final ScrollController? scrollController;
  final AllProductsState state;

  @override
  State<AllItems> createState() => _AllItemsState();
}

class _AllItemsState extends State<AllItems> {
  ScrollController? _internalScrollController;
  ScrollController get _scrollController =>
      widget.scrollController ?? _internalScrollController!;

  @override
  void initState() {
    super.initState();
    if (widget.scrollController == null) {
      _internalScrollController = ScrollController();
    }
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
      context.read<AllProductsCubit>().loadMoreProducts();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(bottom: 16.0.toH),
    child: VerticalProductsGrid<AllProducts>(
      theme: widget.theme,
      products: widget.state.products,
      isLoading: widget.state.status == AllProductsStatus.loading,
      isError: widget.state.status == AllProductsStatus.failure,
      errorMessage: widget.state.errorMessage,
      scrollController: widget.scrollController == null
          ? _scrollController
          : null,
      physics: widget.scrollController != null
          ? const NeverScrollableScrollPhysics()
          : const BouncingScrollPhysics(),
      extractProductData: (product) => ProductData(
        id: product.id,
        name: product.name,
        price: product.price,
        description: product.desc,
        imagePath: product.imagePath,
        offers: product.offers
            .map((o) => ProductOffer(discountPrice: o.disscountPrice))
            .toList(),
      ),
      onProductTap: (product) {
        navigateWithTransition(
          context,
          ProductDetailsView(productId: product.id),
        );
      },
    ),
  );
}

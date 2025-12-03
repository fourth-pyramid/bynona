import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/product_item.dart';
import '../view_model/all_products_cubit.dart';
import '../view_model/all_products_state.dart';

class AllItems extends StatefulWidget {
  const AllItems({required this.theme, this.scrollController, super.key});

  final ThemeData theme;
  final ScrollController? scrollController;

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
    padding: EdgeInsets.fromLTRB(4.toW, 0, 4.toW, 16.toH),
    child: BlocBuilder<AllProductsCubit, AllProductsState>(
      builder: (context, state) {
        const crossAxisCount = 2;
        final spacing = 8.toW;

        return LayoutBuilder(
          builder: (context, constraints) {
            final width =
                (constraints.maxWidth - (crossAxisCount - 1) * spacing) /
                crossAxisCount;

            final imageHeight = 80.toH;
            final titleHeight = 20.toH;
            final descriptionHeight = 30.toH;
            final priceHeight = 40.toH;
            final buttonHeight = 34.toH;
            final verticalPadding = 8.toH * 6;
            final gap = 10.toH;
            final height =
                imageHeight +
                titleHeight +
                descriptionHeight +
                priceHeight +
                buttonHeight +
                gap +
                verticalPadding;
            final childAspectRatio = width / height;

            if (state.status == AllProductsStatus.loading) {
              return Skeletonizer(
                ignoreContainers: true,
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 6,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,

                    childAspectRatio: childAspectRatio,
                  ),
                  itemBuilder: (context, index) => ProductItem(
                    theme: widget.theme,
                    title: 'Loading Product Name',
                    price: '99.99',
                    oldPrice: '129.99',
                    image: '',
                    description: 'Loading product description text here',
                    onTap: () {},
                    maxLines: 5,
                    discount: 20,
                  ),
                ),
              );
            } else if (state.status == AllProductsStatus.failure) {
              return Center(child: Text(state.errorMessage ?? 'Error'));
            } else if (state.status == AllProductsStatus.success) {
              return GridView.builder(
                controller: widget.scrollController == null
                    ? _scrollController
                    : null,
                shrinkWrap: true,
                physics: widget.scrollController != null
                    ? const NeverScrollableScrollPhysics()
                    : null,
                itemCount: state.hasReachedMax
                    ? state.products.length
                    : state.products.length + 1,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,

                  childAspectRatio: childAspectRatio,
                ),
                itemBuilder: (context, index) {
                  if (index >= state.products.length) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  final product = state.products[index];

                  final double price = double.parse(product.price);
                  double finalPrice = price;
                  String oldPrice = '';
                  int? discount;
                  if (product.offers.isNotEmpty) {
                    final offer = product.offers.first;
                    discount = offer.disscountPrice;
                    oldPrice = price.toStringAsFixed(2);
                    finalPrice = price - (price * discount / 100);
                  }

                  return ProductItem(
                    theme: widget.theme,
                    title: product.name,
                    price: finalPrice.toStringAsFixed(2),
                    oldPrice: oldPrice,
                    image: product.imagePath,
                    description: product.desc,
                    onTap: () {},
                    maxLines: 5,
                    discount: discount,
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        );
      },
    ),
  );
}

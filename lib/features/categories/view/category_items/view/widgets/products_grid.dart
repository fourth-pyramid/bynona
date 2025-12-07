import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../core/utils/aspect_ratio_calculator.dart';
import '../../view_model/category_items_cubit.dart';
import '../../view_model/category_items_state.dart';
import '../../../../../../core/utils/responsive_helper.dart';
import '../../../../../../core/utils/widgets/product_item.dart';

class ProductsGrid extends StatefulWidget {
  const ProductsGrid({required this.theme, this.scrollController, super.key});

  final ThemeData theme;
  final ScrollController? scrollController;

  @override
  State<ProductsGrid> createState() => _ProductsGridState();
}

class _ProductsGridState extends State<ProductsGrid> {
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
      context.read<CategoryItemsCubit>().loadMore();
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
    child: BlocBuilder<CategoryItemsCubit, CategoryItemsState>(
      builder: (context, state) => LayoutBuilder(
        builder: (context, constraints) {
          final double childAspectRatio = aspectRatioCalculator(constraints);

          if (state.status == CategoryItemsStatus.loading) {
            return Skeletonizer(
              ignoreContainers: true,
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: childAspectRatio,
                ),
                itemBuilder: (context, index) => ProductItem(
                  theme: widget.theme,
                  title: 'Loading Product Name',
                  price: '99',
                  oldPrice: '129',
                  image: '',
                  description: 'Loading product description',
                  onTap: () {},
                  maxLines: 5,
                  discount: 20,
                  id: 0,
                ),
              ),
            );
          } else if (state.status == CategoryItemsStatus.error) {
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.5,
              child: Center(
                child: Text(
                  state.errorMessage ?? 'حدث خطأ أثناء التحميل',
                  textAlign: TextAlign.center,
                  style: widget.theme.textTheme.titleLarge,
                ),
              ),
            );
          } else if (state.products.isEmpty) {
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.5,
              child: Center(
                child: Text(
                  'لا توجد منتجات في هذا القسم',
                  style: widget.theme.textTheme.titleLarge,
                ),
              ),
            );
          }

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
              crossAxisCount: 2,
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
                oldPrice = price.toStringAsFixed(0);
                finalPrice = price - (price * discount / 100);
              }

              return ProductItem(
                theme: widget.theme,
                title: product.name,
                price: finalPrice.toStringAsFixed(0),
                oldPrice: oldPrice,
                image: product.imagePath,
                description: product.desc,
                onTap: () {},
                maxLines: 5,
                discount: discount,
                id: product.id,
              );
            },
          );
        },
      ),
    ),
  );
}

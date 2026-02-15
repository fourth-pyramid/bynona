import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../core/utils/responsive_helper.dart';
import '../../../../../../core/widgets/app_grid_card.dart';
import '../../../../../../l10n/app_localizations.dart';
import '../../../../core/models/brand.dart' as core_brand;
import '../../../../core/widgets/app_sliver_grid.dart';
import '../../../../core/widgets/product_grid_card.dart';
import '../../../product/model/product.dart';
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
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 6.0.toH),
      sliver: AppSliverGrid<CategoryProduct>(
        items: widget.state.filteredProducts,
        isLoading: widget.state.status == CategoryItemsStatus.loading,
        isError: widget.state.status == CategoryItemsStatus.failure,
        errorMessage: widget.state.errorMessage,
        itemBuilder: (context, product, index) => ProductGridCard(
          product: Product(
            id: product.id ?? 0,
            name: product.name ?? '',
            desc: product.desc ?? '',
            price: product.price ?? '0',
            imagePath: product.imagePath ?? '',
            imagesPath: product.imagesPath ?? [],
            brand: product.brand != null
                ? core_brand.Brand(
                    id: product.brand!.id ?? 0,
                    name: product.brand!.name ?? '',
                    imagePath: product.brand!.imagePath ?? '',
                  )
                : null,
            offers: product.offers,
            variants: product.variants
                ?.map(
                  (v) => Variant(
                    id: v.id,
                    price: v.price,
                    stock: v.stock,
                    imagePath: v.imagePath,
                    imagesPath: v.imagesPath,
                  ),
                )
                .toList(),
          ),
        ),
        loadingBuilder: (context, index) => Skeletonizer(
          child: AppGridCard(
            title: 'Loading Product Name...',
            image: '',
            price: '000',
            priceLabel: localizations.egp_text,
            onTap: () {},
          ),
        ),
      ),
    );
  }
}

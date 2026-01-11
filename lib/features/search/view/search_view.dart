import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';

import '../../product/model/product.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../core/utils/widgets/vertical_products_grid.dart';
import '../../../core/utils/navigation_helper.dart';
import '../../product/model/product_summary.dart';
import '../../../l10n/app_localizations.dart';
import '../../product/view/product_details_view.dart';
import '../view_model/search_cubit.dart';
import '../view_model/search_state.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  Timer? _debounceTimer;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 250), () {
        _focusNode.requestFocus();
      });
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<SearchCubit>().loadMoreProducts();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onSearchChanged(String query) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      context.read<SearchCubit>().search(query);
    });
  }

  ProductSummary _extractProductSummary(Product product) => ProductSummary(
    id: product.id,
    name: product.name,
    price: product.displayPrice,
    description: product.desc,
    imagePath: product.displayImage,
    offers: (product.offers ?? [])
        .map((offer) => BaseOffer(discountPrice: offer.discountPrice.toInt()))
        .toList(),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          focusNode: _focusNode,
          onChanged: _onSearchChanged,
          decoration: InputDecoration(
            hintText: localizations.search_text('Bynona'),
            hintStyle: theme.textTheme.bodyLarge,
            prefixIcon: Icon(Icons.search, size: 25.toW),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      context.read<SearchCubit>().clearSearch();
                    },
                  )
                : null,
            filled: true,
            contentPadding: EdgeInsetsDirectional.symmetric(horizontal: 25.toW),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.toR),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: InternetStateManager(
          onRestoreInternetConnection: () {
            if (_searchController.text.isNotEmpty) {
              context.read<SearchCubit>().search(_searchController.text);
            }
          },
          child: BlocBuilder<SearchCubit, SearchState>(
            builder: (context, searchState) {
              if (searchState.status == SearchStatus.loading) {
                return Center(
                  child: CustomLoadingIndicator(color: theme.primaryColor),
                );
              }

              if (searchState.status == SearchStatus.success) {
                return SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: 4.0.toW,
                          vertical: 8.0.toH,
                        ),
                        child: VerticalProductsGrid<Product>(
                          theme: theme,
                          products: searchState.products,
                          isLoading: false,
                          isError: false,
                          physics: const NeverScrollableScrollPhysics(),
                          extractProductSummary: _extractProductSummary,
                          onProductTap: (product) {
                            navigateWithTransition(
                              context,
                              ProductDetailsView(productId: product.id),
                            );
                          },
                        ),
                      ),
                      if (searchState.isLoadingMore)
                        Padding(
                          padding: EdgeInsetsDirectional.symmetric(
                            vertical: 18.toH,
                          ),
                          child: CustomLoadingIndicator(
                            color: theme.primaryColor,
                          ),
                        ),
                    ],
                  ),
                );
              }

              if (searchState.status == SearchStatus.empty) {
                return Center(
                  child: Text(
                    'لا توجد نتائج',
                    style: theme.textTheme.titleMedium,
                  ),
                );
              }

              if (searchState.status == SearchStatus.failure) {
                return Center(
                  child: Text(
                    searchState.errorMessage ?? 'فشل البحث',
                    style: theme.textTheme.titleMedium,
                  ),
                );
              }

              // SearchStatus.initial - show search suggestions or empty state
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.search,
                      size: 80.toW,
                      color: theme.iconTheme.color?.withValues(alpha: 0.3),
                    ),
                    SizedBox(height: 16.toH),
                    Text(
                      'ابحث عن المنتجات',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.textTheme.bodyMedium?.color?.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

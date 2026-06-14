import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/app_sliver_grid.dart';
import 'package:bynona/core/widgets/custom_loading_indicator.dart';
import 'package:bynona/core/widgets/product_grid_card.dart';
import 'package:bynona/features/product/model/product.dart';
import 'package:bynona/features/search/view_model/search_cubit.dart';
import 'package:bynona/features/search/view_model/search_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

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
      Future.delayed(const Duration(milliseconds: 250), _focusNode.requestFocus);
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
      unawaited(context.read<SearchCubit>().loadMoreProducts());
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
      unawaited(context.read<SearchCubit>().search(query));
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: TextField(
        controller: _searchController,
        focusNode: _focusNode,
        onChanged: _onSearchChanged,
        decoration: InputDecoration(
          hintText: context.l10n.search_text('Bynona'),
          hintStyle: context.theme.textTheme.bodyLarge,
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
            unawaited(context.read<SearchCubit>().search(_searchController.text));
          }
        },
        child: BlocBuilder<SearchCubit, SearchState>(
          builder: (context, searchState) {
            if (searchState.status == SearchStatus.loading) {
              return Center(
                child: CustomLoadingIndicator(
                  color: context.theme.primaryColor,
                ),
              );
            }

            if (searchState.status == SearchStatus.success) {
              return CustomScrollView(
                controller: _scrollController,
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 6.0.toH),
                    sliver: AppSliverGrid<Product>(
                      items: searchState.products,
                      isLoading: false,
                      itemBuilder: (context, product, index) =>
                          ProductGridCard(product: product),
                    ),
                  ),
                  if (searchState.isLoadingMore)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsetsDirectional.symmetric(
                          vertical: 18.toH,
                        ),
                        child: CustomLoadingIndicator(
                          color: context.theme.primaryColor,
                        ),
                      ),
                    ),
                ],
              );
            }

            if (searchState.status == SearchStatus.empty) {
              return Center(
                child: Text(
                  'لا توجد نتائج', // You might want to localize this too if available in l10n
                  style: context.theme.textTheme.titleMedium,
                ),
              );
            }

            if (searchState.status == SearchStatus.failure) {
              return Center(
                child: Text(
                  searchState.errorMessage ??
                      'فشل البحث', // You might want to localize this too
                  style: context.theme.textTheme.titleMedium,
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
                    color: context.theme.iconTheme.color?.withValues(
                      alpha: 0.3,
                    ),
                  ),
                  SizedBox(height: 16.toH),
                  Text(
                    'ابحث عن المنتجات', // You might want to localize this too
                    style: context.theme.textTheme.titleMedium?.copyWith(
                      color: context.theme.textTheme.bodyMedium?.color
                          ?.withValues(alpha: 0.6),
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

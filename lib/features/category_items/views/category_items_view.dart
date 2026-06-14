import 'dart:async';

import 'package:bynona/core/di/locator.dart';
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_loading_indicator.dart';
import 'package:bynona/features/category_items/services/category_items_service.dart';
import 'package:bynona/features/category_items/viewmodels/category_items_cubit.dart';
import 'package:bynona/features/category_items/viewmodels/category_items_state.dart';
import 'package:bynona/features/category_items/views/widgets/category_items_empty_state.dart';
import 'package:bynona/features/category_items/views/widgets/category_items_grid.dart';
import 'package:bynona/features/category_items/views/widgets/search_and_filters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

class CategoryItemsView extends StatefulWidget {
  const CategoryItemsView({
    required this.fetchType,
    this.categoryName,
    this.categoryId,
    super.key,
  });

  final ItemFetchType fetchType;
  final String? categoryName;
  final int? categoryId;

  @override
  State<CategoryItemsView> createState() => _CategoryItemsViewState();
}

class _CategoryItemsViewState extends State<CategoryItemsView> {
  final ScrollController _scrollController = ScrollController();
  bool _showBackToTopButton = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 500 && !_showBackToTopButton) {
      setState(() {
        _showBackToTopButton = true;
      });
    } else if (_scrollController.offset <= 500 && _showBackToTopButton) {
      setState(() {
        _showBackToTopButton = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Determine the title based on fetch type
    String title;
    switch (widget.fetchType) {
      case ItemFetchType.category:
        title = widget.categoryName ?? context.l10n.products_plural_text;
        break;
      case ItemFetchType.recently:
        title = context.l10n.recently_arrived_text;
        break;
      case ItemFetchType.offers:
        title = context.l10n.offers_discount_text;
        break;
    }

    return BlocProvider(
      create: (context) {
        final cubit = getIt<CategoryItemsCubit>(
          param1: widget.fetchType,
          param2: widget.categoryId,
        );
        unawaited(cubit.fetchItems());
        return cubit;
      },
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: BlocBuilder<CategoryItemsCubit, CategoryItemsState>(
          builder: (context, state) => InternetStateManager(
            noInternetScreen: const NoInternetScreen(),
            onRestoreInternetConnection: () {
              unawaited(context.read<CategoryItemsCubit>().fetchItems());
            },
            child: RefreshIndicator(
              onRefresh: () async {
                await context.read<CategoryItemsCubit>().fetchItems();
              },
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  // ==================== Search Field & Filters ====================
                  const SliverToBoxAdapter(child: SearchAndFilters()),

                  // ==================== Products Grid ====================
                  CategoryItemsGrid(
                    state: state,
                    theme: theme,
                    scrollController: _scrollController,
                    emptyWidget: const CategoryItemsEmptyState(),
                  ),
                  if (state.status == CategoryItemsStatus.success &&
                      !state.hasReachedMax)
                    SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsetsDirectional.symmetric(
                            vertical: 10.toH,
                          ),
                          child: CustomLoadingIndicator(
                            color: theme.primaryColor,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: _showBackToTopButton
            ? FloatingActionButton(
                mini: true,
                backgroundColor: theme.primaryColor.withAlpha(
                  (0.5 * 255).toInt(),
                ),
                onPressed: () {
                  unawaited(
                    _scrollController.animateTo(
                      0,
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    ),
                  );
                },
                child: const Icon(Icons.arrow_upward, color: Colors.white),
              )
            : null,
        floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
      ),
    );
  }
}

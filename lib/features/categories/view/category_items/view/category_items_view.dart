import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../repo/category_items_repo.dart';
import '../service/category_items_service.dart';
import '../view_model/category_items_cubit.dart';
import 'widgets/products_grid.dart';
import 'widgets/search_and_filters.dart';

class CategoryItemsView extends StatelessWidget {
  const CategoryItemsView({
    required this.isRecently,
    required this.categoryName,
    required this.categoryId,
    super.key,
  });

  final String categoryName;
  final int categoryId;
  final bool isRecently;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => CategoryItemsCubit(
      repository: CategoryItemsRepo(service: CategoryItemsService()),
    ),
    child: _CategoryItemsContent(
      categoryName: categoryName,
      categoryId: categoryId,
      isRecently: isRecently,
    ),
  );
}

class _CategoryItemsContent extends StatefulWidget {
  const _CategoryItemsContent({
    required this.isRecently,
    required this.categoryName,
    required this.categoryId,
  });

  final String categoryName;
  final int categoryId;
  final bool isRecently;

  @override
  State<_CategoryItemsContent> createState() => _CategoryItemsContentState();
}

class _CategoryItemsContentState extends State<_CategoryItemsContent> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    initCubit();
  }

  Future<void> initCubit() async {
    if (!mounted) return;
    await context.read<CategoryItemsCubit>().getCategoryItems(
      categoryId: widget.categoryId,
      isRecently: widget.isRecently,
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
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
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.categoryName)),
    body: SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {
          await context.read<CategoryItemsCubit>().getCategoryItems(
            categoryId: widget.categoryId,
            refresh: true,
            isRecently: widget.isRecently,
          );
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              // ==================== Search Field & Filters (extracted) ====================
              const SearchAndFilters(),

              // ==================== Products Grid (extracted) ====================
              ProductsGrid(
                scrollController: _scrollController,
                theme: Theme.of(context),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

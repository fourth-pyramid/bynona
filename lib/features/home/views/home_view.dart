import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

import '../../search/view/widgets/search_text_field.dart';
import '../viewmodels/home_cubit.dart';
import 'widgets/home_all_products_section.dart';
import 'widgets/home_banner_slider.dart';
import 'widgets/home_offers_section.dart';
import 'widgets/home_recently_added_section.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, this.onShowAllSections});
  final VoidCallback? onShowAllSections;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _scrollController = ScrollController();
  bool _showBackToTopButton = false;

  @override
  void dispose() {
    _scrollController
      ..dispose()
      ..removeListener(_onScroll);

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initData();
    _scrollController.addListener(_onScroll);
  }

  void _initData() {
    context.read<HomeCubit>().fetchAllData();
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
    if (_isBottom) {
      context.read<HomeCubit>().loadMoreProducts();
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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: SearchTextField(theme: theme)),
      body: SafeArea(
        child: InternetStateManager(
          onRestoreInternetConnection: _initData,
          child: RefreshIndicator(
            onRefresh: () async => context.read<HomeCubit>().fetchAllData(),
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                const SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HomeBannerSlider(),
                      HomeOffersSection(),
                      HomeRecentlyAddedSection(),
                    ],
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                  sliver: const HomeAllProductsSection(),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: _showBackToTopButton
          ? FloatingActionButton(
              mini: true,
              backgroundColor: theme.primaryColor.withValues(alpha: 0.5),
              onPressed: () {
                _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              },
              child: const Icon(Icons.arrow_upward, color: Colors.white),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
    );
  }
}

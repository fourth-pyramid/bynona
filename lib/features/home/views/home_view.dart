import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/features/home/viewmodels/home_cubit.dart';
import 'package:bynona/features/home/views/widgets/home_all_products_section.dart';
import 'package:bynona/features/home/views/widgets/home_banner_slider.dart';
import 'package:bynona/features/home/views/widgets/home_offers_section.dart';
import 'package:bynona/features/home/views/widgets/home_recently_added_section.dart';
import 'package:bynona/features/search/view/widgets/search_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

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
    unawaited(context.read<HomeCubit>().fetchAllData());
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
      unawaited(context.read<HomeCubit>().loadMoreProducts());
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
    appBar: AppBar(title: const SearchTextField()),
    body: SafeArea(
      child: InternetStateManager(
        onRestoreInternetConnection: _initData,
        child: RefreshIndicator(
          onRefresh: () async => context.read<HomeCubit>().fetchAllData(),
          child: CustomScrollView(
            controller: _scrollController,
            slivers: const [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeBannerSlider(),
                    HomeOffersSection(),
                    HomeRecentlyAddedSection(),
                  ],
                ),
              ),
              HomeAllProductsSection(),
            ],
          ),
        ),
      ),
    ),
    floatingActionButton: _showBackToTopButton
        ? FloatingActionButton(
            mini: true,
            backgroundColor: context.colorScheme.primary.withValues(alpha: 0.5),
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
  );
}

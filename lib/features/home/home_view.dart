import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../core/utils/navigation_helper.dart';
import '../../core/utils/responsive_helper.dart';
import '../../core/widgets/app_grid_card.dart';
import '../../core/widgets/app_sliver_grid.dart';
import '../../core/widgets/app_sliver_list.dart';
import '../../core/widgets/custom_loading_indicator.dart';
import '../../core/widgets/favorite_button.dart';
import '../../core/widgets/product_grid_card.dart';
import '../../l10n/app_localizations.dart';
import '../category_items/service/category_items_service.dart';
import '../category_items/view/category_items_view.dart';
import '../product/model/product.dart';
import '../product/model/product_summary.dart';
import '../search/view/widgets/search_text_field.dart';
import 'all_products/view_model/all_products_cubit.dart';
import 'all_products/view_model/all_products_state.dart';
import 'banner/view_model/banner_cubit.dart';
import 'offer_products/view_model/offer_items_cubit.dart';
import 'offer_products/view_model/offer_items_state.dart';
import 'recently_products/view_model/recently_items_cubit.dart';
import 'recently_products/view_model/recently_items_state.dart';
import 'widgets/slider_widget.dart';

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
    initCubit();
    _scrollController.addListener(_onScroll);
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
      context.read<AllProductsCubit>().loadMoreProducts();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  Future<void> initCubit() async {
    Future.wait([
      context.read<AllProductsCubit>().fetchProducts(),
      context.read<RecentlyItemsCubit>().fetchRecentlyItems(),
      context.read<OfferItemsCubit>().fetchOfferItems(),
      context.read<BannerCubit>().fetchBanners(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: SearchTextField(theme: theme)),
      body: SafeArea(
        child: InternetStateManager(
          onRestoreInternetConnection: initCubit,
          child: RefreshIndicator(
            onRefresh: () => Future.wait([
              context.read<AllProductsCubit>().fetchProducts(),
              context.read<RecentlyItemsCubit>().fetchRecentlyItems(),
              context.read<OfferItemsCubit>().fetchOfferItems(),
              context.read<BannerCubit>().fetchBanners(),
            ]),
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SliderWidget(),
                      _buildOffersSection(localizations),

                      _buildRecentlyItemsSection(localizations),
                    ],
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 6.0.toH),
                  sliver: _buildAllProductsSliverSection(localizations),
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

  Widget _buildRecentlyItemsSection(AppLocalizations localizations) => Padding(
    padding: EdgeInsetsDirectional.symmetric(
      vertical: 5.0.toH,
      horizontal: 6.0.toH,
    ),
    child: BlocBuilder<RecentlyItemsCubit, RecentlyItemsState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.products.isNotEmpty) ...[
            Padding(
              padding: EdgeInsetsDirectional.only(
                start: 16.0.toW,
                end: 10.0.toW,
                bottom: 7.toH,
                top: 7.toH,
              ),
              child: Text(
                localizations.recently_arrived_text,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
            AppSliverList<Product>(
              theme: Theme.of(context),
              products: state.products,
              isLoading: state.status == RecentlyItemsStatus.loading,
              isError: state.status == RecentlyItemsStatus.failure,
              errorMessage: state.errorMessage,
              extractProductSummary: _extractProductSummary,
              favoriteButtonBuilder: (product) =>
                  FavoriteButton(productId: product.id, product: product),
            ),
          ],
        ],
      ),
    ),
  );

  Widget _buildOffersSection(AppLocalizations localizations) => Padding(
    padding: EdgeInsetsDirectional.symmetric(
      vertical: 5.0.toH,
      horizontal: 6.0.toH,
    ),
    child: BlocBuilder<OfferItemsCubit, OfferItemsState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.products.isNotEmpty) ...[
            _buildSectionHeader(
              title: localizations.offers_discount_text,
              onTap: () => navigateWithTransition(
                context,
                const CategoryItemsView(fetchType: ItemFetchType.offers),
              ),
            ),
            AppSliverList<Product>(
              theme: Theme.of(context),
              products: state.products,
              isLoading: state.status == OfferItemsStatus.loading,
              isError: state.status == OfferItemsStatus.failure,
              errorMessage: state.errorMessage,
              extractProductSummary: _extractProductSummary,
              favoriteButtonBuilder: (product) =>
                  FavoriteButton(productId: product.id, product: product),
            ),
          ],
        ],
      ),
    ),
  );

  Widget _buildAllProductsSliverSection(AppLocalizations localizations) =>
      BlocBuilder<AllProductsCubit, AllProductsState>(
        builder: (context, state) => SliverMainAxisGroup(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 16.0.toW,
                  end: 10.0.toW,
                  bottom: 7.toH,
                  top: 7.toH,
                ),
                child: Text(
                  localizations.all_products_text,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
                ),
              ),
            ),
            AppSliverGrid<Product>(
              items: state.products,
              isLoading: state.status == AllProductsStatus.loading,
              isError: state.status == AllProductsStatus.failure,
              errorMessage: state.errorMessage,
              itemBuilder: (context, product, index) =>
                  ProductGridCard(product: product),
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
            if (state.status == AllProductsStatus.success &&
                !state.hasReachedMax)
              SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: EdgeInsetsDirectional.symmetric(vertical: 18.toH),
                    child: CustomLoadingIndicator(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ),
          ],
        ),
      );

  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onTap,
  }) => Padding(
    padding: EdgeInsetsDirectional.only(start: 16.0.toW, end: 10.0.toW),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
        ),
        TextButton(onPressed: onTap, child: const Text('عرض المزيد')),
      ],
    ),
  );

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
}

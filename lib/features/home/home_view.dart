import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_loading_indicator.dart';
import '../../core/utils/widgets/vertical_products_grid.dart';

import '../../l10n/app_localizations.dart';
import '../category_items/service/category_items_service.dart';
import '../category_items/view/category_items_view.dart';
import '../product/view/product_details_view.dart';
import 'all_products/view_model/all_products_cubit.dart';
import '../search/view/widgets/search_text_field.dart';
import 'all_products/view_model/all_products_state.dart';
import '../../core/utils/widgets/horizintal_products_list.dart';
import 'offer_products/view_model/offer_items_cubit.dart';
import 'offer_products/view_model/offer_items_state.dart';
import '../product/model/product.dart';
import 'banner/view_model/banner_cubit.dart';
import 'recently_products/view_model/recently_items_cubit.dart';
import 'recently_products/view_model/recently_items_state.dart';
import '../../core/utils/navigation_helper.dart';
import '../product/model/product_summary.dart';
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
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SliderWidget(),
                  _buildRecentlyItemsSection(localizations),
                  _buildOffersSection(localizations),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6.0.toH),
                    child: _buildAllProductsSection(localizations),
                  ),
                ],
              ),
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
    padding: EdgeInsetsDirectional.symmetric(vertical: 5.0.toH),
    child: BlocBuilder<RecentlyItemsCubit, RecentlyItemsState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.products.isNotEmpty) ...[
            _buildSectionHeader(
              title: localizations.recently_arrived_text,
              onTap: () => navigateWithTransition(
                context,
                const CategoryItemsView(fetchType: ItemFetchType.recently),
              ),
            ),
            HorizontalProductsList<Product>(
              theme: Theme.of(context),
              products: state.products,
              isLoading: state.status == RecentlyItemsStatus.loading,
              isError: state.status == RecentlyItemsStatus.failure,
              errorMessage: state.errorMessage,
              extractProductSummary: _extractProductSummary,
            ),
          ],
        ],
      ),
    ),
  );

  Widget _buildOffersSection(AppLocalizations localizations) =>
      BlocBuilder<OfferItemsCubit, OfferItemsState>(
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
              HorizontalProductsList<Product>(
                theme: Theme.of(context),
                products: state.products,
                isLoading: state.status == OfferItemsStatus.loading,
                isError: state.status == OfferItemsStatus.failure,
                errorMessage: state.errorMessage,
                extractProductSummary: _extractProductSummary,
              ),
            ],
          ],
        ),
      );

  Widget _buildAllProductsSection(AppLocalizations localizations) =>
      BlocBuilder<AllProductsCubit, AllProductsState>(
        builder: (context, state) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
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
            Padding(
              padding: EdgeInsetsDirectional.only(
                bottom: 16.0.toH,
                start: 4.toW,
                end: 4.toW,
              ),
              child: VerticalProductsGrid<Product>(
                theme: Theme.of(context),
                products: state.products,
                isLoading: state.status == AllProductsStatus.loading,
                isError: state.status == AllProductsStatus.failure,
                errorMessage: state.errorMessage,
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
            if (state.status == AllProductsStatus.success &&
                !state.hasReachedMax)
              Center(
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(vertical: 18.toH),
                  child: CustomLoadingIndicator(
                    color: Theme.of(context).primaryColor,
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
        IconButton(
          onPressed: onTap,
          icon: const Icon(Icons.arrow_forward, size: 30),
        ),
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

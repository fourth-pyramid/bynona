import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_loading_indicator.dart';
import 'all_items/view_model/all_products_cubit.dart';
import '../../core/utils/widgets/search_text_field.dart';
import 'all_items/view/all_items_grid_view.dart';
import 'all_items/view_model/all_products_state.dart';
import '../../core/utils/widgets/horizintal_products_list.dart';
import 'offer_items/view_model/offer_items_cubit.dart';
import 'offer_items/view_model/offer_items_state.dart';
import 'recently_items/model/recently_item_response/datum.dart';
import 'recently_items/view_model/recently_items_cubit.dart';
import 'recently_items/view_model/recently_items_state.dart';
import '../../core/utils/navigation_helper.dart';
import '../../core/utils/widgets/product_data_model.dart';
import '../categories/view/category_items/service/category_items_service.dart';
import '../categories/view/category_items/view/category_items_view.dart';
import 'widgets/slider_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, this.onShowAllSections});
  final VoidCallback? onShowAllSections;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    initCubit();
  }

  Future<void> initCubit() async {
    Future.wait([
      context.read<AllProductsCubit>().fetchProducts(),
      context.read<RecentlyItemsCubit>().fetchRecentlyItems(),
      context.read<OfferItemsCubit>().fetchOfferItems(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50.toH,
        title: SearchTextField(theme: theme),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => Future.wait([
            context.read<AllProductsCubit>().fetchProducts(),
            context.read<RecentlyItemsCubit>().fetchRecentlyItems(),
            context.read<OfferItemsCubit>().fetchOfferItems(),
          ]),
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SliderWidget(),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.0.toH),
                  child: BlocBuilder<RecentlyItemsCubit, RecentlyItemsState>(
                    builder: (context, state) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ColoredBox(
                          color: Colors.white,
                          child: Padding(
                            padding: EdgeInsetsDirectional.only(
                              start: 16.0.toW,
                              end: 10.0.toW,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'وصل حديثاً',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    navigateWithTransition(
                                      context,
                                      const CategoryItemsView(
                                        fetchType: ItemFetchType.recently,
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.arrow_forward,
                                    size: 30,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        HorizontalProductsList<Datum>(
                          theme: theme,
                          products: state.products,
                          isLoading:
                              state.status == RecentlyItemsStatus.loading,
                          isError: state.status == RecentlyItemsStatus.failure,
                          errorMessage: state.errorMessage,
                          extractProductData: (product) => ProductData(
                            id: product.id ?? 0,
                            name: product.name ?? '',
                            price: product.price ?? '',
                            description: product.desc ?? '',
                            imagePath: product.imagePath ?? '',
                            offers: product.offers!
                                .map(
                                  (offer) => ProductOffer(
                                    discountPrice: offer.disscountPrice ?? 0,
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                BlocBuilder<OfferItemsCubit, OfferItemsState>(
                  builder: (context, state) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ColoredBox(
                        color: Colors.white,
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: 16.0.toW,
                            end: 10.0.toW,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'الخصومات والعروض',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  navigateWithTransition(
                                    context,
                                    const CategoryItemsView(
                                      fetchType: ItemFetchType.offers,
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.arrow_forward, size: 30),
                              ),
                            ],
                          ),
                        ),
                      ),
                      HorizontalProductsList<Datum>(
                        theme: theme,
                        products: state.products,
                        isLoading: state.status == OfferItemsStatus.loading,
                        isError: state.status == OfferItemsStatus.failure,
                        errorMessage: state.errorMessage,
                        extractProductData: (product) => ProductData(
                          id: product.id ?? 0,
                          name: product.name ?? '',
                          price: product.price ?? '',
                          description: product.desc ?? '',
                          imagePath: product.imagePath ?? '',
                          offers: product.offers!
                              .map(
                                (offer) => ProductOffer(
                                  discountPrice: offer.disscountPrice ?? 0,
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5.toH),

                BlocBuilder<AllProductsCubit, AllProductsState>(
                  builder: (context, state) => Column(
                    children: [
                      ColoredBox(
                        color: Colors.white,
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: 16.0.toW,
                            end: 10.0.toW,
                            bottom: 7.toH,
                            top: 7.toH,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'كل المنتجات',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      AllItems(
                        theme: theme,
                        scrollController: _scrollController,
                        state: state,
                      ),

                      if (state.status == AllProductsStatus.success &&
                          !state.hasReachedMax)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 18.toH),
                          child: CustomLoadingIndicator(
                            color: theme.primaryColor,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

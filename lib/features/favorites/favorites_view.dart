import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/favorite_cubit.dart';
import '../product/model/product.dart';
import '../../core/service/service_locator.dart';
import '../../core/utils/navigation_helper.dart';
import '../../core/utils/responsive_helper.dart';
import '../product/model/product_summary.dart';
import '../../core/utils/widgets/vertical_products_grid.dart';
import '../product/view/product_details_view.dart';
import '../../l10n/app_localizations.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.favorite_text)),
      body: SafeArea(
        child: InternetStateManager(
          onRestoreInternetConnection: () =>
              getIt<FavoriteCubit>().getFavorites(),
          child: BlocProvider.value(
            value: getIt<FavoriteCubit>(),
            child: BlocBuilder<FavoriteCubit, FavoriteState>(
              builder: (context, state) {
                final List<Product> products = state is FavoriteLoaded
                    ? state.favoriteProducts
                    : state is FavoriteSuccess
                    ? state.favoriteProducts
                    : [];

                final isLoading = state is FavoriteLoading;
                final isError = state is FavoriteError;

                if (products.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border_outlined,
                          size: 64.toW,
                          color: theme.colorScheme.primary,
                        ),
                        SizedBox(height: 16.toH),
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.no_favorite_products_text,
                          style: theme.textTheme.titleMedium,
                        ),
                        SizedBox(height: 8.toH),
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.products_favorites_empty_text,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.fromLTRB(4.0, 8.0, 4.0, 12),

                  child: VerticalProductsGrid<Product>(
                    theme: theme,
                    products: products,
                    isLoading: isLoading,
                    isError: isError,
                    errorMessage: state is FavoriteError ? state.message : null,
                    extractProductSummary: _extractProductSummary,
                    onProductTap: (product) => navigateWithTransition(
                      context,
                      ProductDetailsView(productId: product.id),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  ProductSummary _extractProductSummary(Product product) => ProductSummary(
    id: product.id,
    name: product.name,
    price: product.displayPrice,
    description: product.desc,
    imagePath: product.displayImage,
    offers:
        product.offers
            ?.map((o) => BaseOffer(discountPrice: o.discountPrice.toInt()))
            .toList() ??
        [],
  );
}

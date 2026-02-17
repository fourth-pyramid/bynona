import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';

import '../../../core/di/locator.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_sliver_grid.dart';
import '../../../core/widgets/product_grid_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../product/model/product.dart';
import '../viewmodels/favorite_cubit.dart';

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

                return CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: 6.0.toH),
                      sliver: AppSliverGrid<Product>(
                        items: products,
                        isLoading: isLoading,
                        isError: isError,
                        errorMessage: state is FavoriteError
                            ? state.message
                            : null,
                        itemBuilder: (context, product, index) =>
                            ProductGridCard(product: product),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../l10n/app_localizations.dart';
import '../../service/service_locator.dart';
import '../../service/auth_service.dart';
import '../../theme/app_colors.dart';
import '../favorite/cubit/favorite_cubit.dart';
import '../functions/show_login_dialog.dart';
import '../aspect_ratio_calculator.dart';
import 'product_data_model.dart';
import 'product_item.dart';
import '../../models/product.dart';
import '../../models/offer.dart';

class VerticalProductsGrid<T> extends StatelessWidget {
  const VerticalProductsGrid({
    required this.theme,
    required this.products,
    required this.isLoading,
    required this.isError,
    required this.extractProductData,
    required this.onProductTap,
    this.errorMessage,
    this.scrollController,
    this.physics,
    super.key,
    this.emptyWidget = const EmptyWidget(),
  });

  final ThemeData theme;
  final List<T> products;
  final bool isLoading;
  final bool isError;
  final String? errorMessage;
  final ScrollController? scrollController;
  final ProductData Function(T) extractProductData;
  final void Function(T) onProductTap;
  final ScrollPhysics? physics;
  final Widget? emptyWidget;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final double childAspectRatio = aspectRatioCalculator(constraints);

      if (isLoading) {
        return Skeletonizer(
          ignoreContainers: true,
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 6,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: childAspectRatio,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
            ),
            itemBuilder: (context, index) => ProductItem(
              theme: theme,
              title: 'Loading Product Name',
              price: '99.99',
              oldPrice: '129.99',
              image: '',
              description: 'Loading product description',
              onTap: () {},
              discount: 20,
              id: 0,
              favoriteTap: () {},
            ),
          ),
        );
      } else if (isError) {
        return Center(child: Text(errorMessage ?? 'Error'));
      } else if (products.isEmpty) {
        return emptyWidget!;
      }

      return GridView.builder(
        controller: scrollController,
        shrinkWrap: true,
        physics: physics,
        itemCount: products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
          crossAxisCount: 2,
          childAspectRatio: childAspectRatio,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          final productData = extractProductData(product);
          final double price = double.parse(productData.price);
          double finalPrice = price;
          String oldPrice = '';
          int? discount;

          if (productData.offers.isNotEmpty) {
            final offer = productData.offers.first;
            discount = offer.discountPrice;
            oldPrice = price.toStringAsFixed(0);
            finalPrice = price - (price * discount / 100);
          }

          return BlocBuilder<FavoriteCubit, FavoriteState>(
            bloc: getIt<FavoriteCubit>(),
            buildWhen: (previous, current) {
              if (current is FavoriteLoaded || current is FavoriteSuccess) {
                final prevIds = (previous is FavoriteLoaded)
                    ? previous.favoriteIds
                    : (previous is FavoriteSuccess)
                    ? previous.favoriteIds
                    : <int>{};
                final currIds = (current is FavoriteLoaded)
                    ? current.favoriteIds
                    : (current is FavoriteSuccess)
                    ? current.favoriteIds
                    : <int>{};
                return prevIds.contains(productData.id) !=
                    currIds.contains(productData.id);
              }
              return false;
            },
            builder: (context, state) {
              final isFav = getIt<FavoriteCubit>().isFavorite(productData.id);
              return ProductItem(
                theme: theme,
                title: productData.name,
                price: finalPrice.toStringAsFixed(0),
                oldPrice: oldPrice,
                image: productData.imagePath,
                description: productData.description,
                onTap: () => onProductTap(product),
                discount: discount,
                id: productData.id,
                isFavorite: isFav,
                favoriteTap: () {
                  if (getIt<AuthService>().isLoggedIn) {
                    final currentProduct = products[index];
                    getIt<FavoriteCubit>().addFavorite(
                      productId: productData.id,
                      product: currentProduct is Product
                          ? currentProduct
                          : Product(
                              id: productData.id,
                              name: productData.name,
                              desc: productData.description,
                              price: productData.price,
                              imagePath: productData.imagePath,
                              imagesPath: [],
                              offers: productData.offers
                                  .map(
                                    (o) => Offer(
                                      id: 0,
                                      start: '',
                                      end: '',
                                      productId: productData.id,
                                      createdAt: '',
                                      updatedAt: '',
                                      title: '',
                                      desc: '',
                                      discountPrice: o.discountPrice.toDouble(),
                                    ),
                                  )
                                  .toList(),
                            ),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(getIt<FavoriteCubit>().successMessage),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  } else {
                    showLoginDialog(context);
                  }
                },
              );
            },
          );
        },
      );
    },
  );
}

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_off, size: 80, color: AppColors.primary),
          const SizedBox(height: 16),
          Text(
            localizations.no_products_in_section_text,
            style: const TextStyle(fontSize: 20, color: AppColors.primary),

            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            localizations.browse_other_sections_text,
            style: const TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

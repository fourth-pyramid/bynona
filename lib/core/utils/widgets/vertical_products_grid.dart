import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../service/service_locator.dart';
import '../../cubit/favorite_cubit/favorite_cubit.dart';
import '../aspect_ratio_calculator.dart';
import '../responsive_helper.dart';
import 'product_data_model.dart';
import 'product_item.dart';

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
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.search_off,
                size: 80.toW,
                color: theme.colorScheme.primary.withAlpha((0.5 * 255).toInt()),
              ),
              SizedBox(height: 16.toH),
              Text(
                'لا يوجد منتجات في هذا القسم حالياً',
                style: theme.textTheme.titleMedium!.copyWith(
                  color: theme.colorScheme.onSurface.withAlpha(
                    (0.7 * 255).toInt(),
                  ),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10.toH),
              Text(
                'تصفّح الأقسام الأخرى للعثور على ما تحتاجه',
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: theme.colorScheme.onSurface.withAlpha(
                    (0.5 * 255).toInt(),
                  ),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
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
                  getIt<FavoriteCubit>().addFavorite(productId: productData.id);
                },
              );
            },
          );
        },
      );
    },
  );
}

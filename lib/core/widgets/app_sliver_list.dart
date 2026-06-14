import 'dart:async';

import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/app_list_card.dart';
import 'package:bynona/features/product/model/product_summary.dart';
import 'package:bynona/features/product/view/product_details_view.dart';
import 'package:bynona/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppSliverList<T> extends StatelessWidget {
  const AppSliverList({
    required this.theme,
    required this.products,
    required this.isLoading,
    required this.isError,
    required this.extractProductSummary,
    this.favoriteButtonBuilder,
    this.errorMessage,
    this.maxItems = 10,
    super.key,
  });

  final ThemeData theme;
  final List<T> products;
  final bool isLoading;
  final bool isError;
  final String? errorMessage;
  final int maxItems;
  final ProductSummary Function(T) extractProductSummary;
  final Widget Function(T)? favoriteButtonBuilder;

  double _cardWidth(double maxWidth) {
    if (maxWidth >= 1200) return maxWidth * 0.28;
    if (maxWidth >= 800) return maxWidth * 0.42;
    return maxWidth * 0.7;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final cardWidth = _cardWidth(constraints.maxWidth);

      if (isLoading) {
        return _buildSkeleton(cardWidth);
      }

      if (isError) {
        return Center(
          child: Text(
            errorMessage ?? 'Error',
            style: theme.textTheme.bodyMedium,
          ),
        );
      }

      if (products.isEmpty) {
        return Center(
          child: Text('لا توجد منتجات', style: theme.textTheme.bodyMedium),
        );
      }

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: IntrinsicHeight(
          child: Row(
            children: List.generate(
              products.length > maxItems ? maxItems : products.length,
              (index) {
                final product = extractProductSummary(products[index]);

                return Padding(
                  padding: const EdgeInsetsDirectional.only(end: 12),
                  child: SizedBox(
                    width: cardWidth,
                    child: _buildProductCard(
                      context,
                      product,
                      originalItem: products[index],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );
    },
  );

  // =======================
  // 🔹 Product Card
  // =======================
  Widget _buildProductCard(
    BuildContext context,
    ProductSummary product, {
    required T originalItem,
  }) {
    final price = double.tryParse(product.price) ?? 0;
    var finalPrice = price;
    var oldPrice = '';
    int? discount;

    if (product.offers.isNotEmpty) {
      final offer = product.offers.first;
      discount = offer.discountPrice;
      oldPrice = price.toStringAsFixed(0);
      finalPrice = price - (price * discount / 100);
    }

    return AppListCard(
      title: product.name,
      price: finalPrice.toStringAsFixed(0),
      oldPrice: oldPrice,
      description: product.description,
      image: product.imagePath,
      discount: discount,
      favoriteButton: favoriteButtonBuilder?.call(originalItem),
      priceLabel: AppLocalizations.of(context)!.egp_text,
      discountLabel: AppLocalizations.of(context)!.discount_text,
      onTap: () {
        unawaited(
          navigateWithTransition<void>(
            context,
            ProductDetailsView(productId: product.id),
          ),
        );
      },
    );
  }

  // =======================
  // 🔹 Skeleton
  // =======================
  Widget _buildSkeleton(double cardWidth) => Skeletonizer(
    ignoreContainers: true,
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsetsDirectional.symmetric(horizontal: 12.toW),
      child: IntrinsicHeight(
        child: Row(
          children: List.generate(
            3,
            (_) => Padding(
              padding: const EdgeInsetsDirectional.only(end: 12),
              child: SizedBox(
                width: cardWidth,
                child: AppListCard(
                  title: 'Loading',
                  price: '99',
                  oldPrice: '129',
                  description: 'Loading description',
                  image: '',
                  discount: 20,
                  onTap: () {},
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

import 'dart:async';

import 'package:bynona/core/models/offer.dart' as core_offer;
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/favorite_button.dart';
import 'package:bynona/features/product/model/product.dart' as core_product;
import 'package:bynona/features/product/model/product_details_response.dart';
import 'package:bynona/features/product/view/widgets/product_image_carousel.dart';
import 'package:bynona/features/product/view/widgets/product_share_helper.dart';
import 'package:flutter/material.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({
    required this.product,
    this.selectedVariant,
    super.key,
  });

  final ProductDetail product;
  final ProductVariant? selectedVariant;

  @override
  Widget build(BuildContext context) {
    /// 1. Construction of image list
    final images = _getImages();

    /// 2. Price and Offer calculations
    final displayPrice = selectedVariant?.price ?? product.displayPrice;
    final price = double.tryParse(displayPrice) ?? 0;
    final activeOffer = selectedVariant?.offers?.firstOrNull;

    double? discountedPrice;
    if (activeOffer?.disscountPrice != null) {
      final discountPercentage = activeOffer!.disscountPrice;
      discountedPrice = price - (price * discountPercentage / 100);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 1. actions (offer, share, favorite)
        _ActionsRow(
          product: product,
          selectedVariant: selectedVariant,
          displayPrice: displayPrice,
          discountedPrice: discountedPrice,
          activeOffer: activeOffer,
        ),

        /// 2. images
        ProductImageCarousel(images: images),

        /// 3. Brand and rating
        _BrandAndRatingRow(product: product),

        /// 4. name and price side by side
        _NameAndPriceRow(
          product: product,
          price: price,
          discountedPrice: discountedPrice,
        ),
      ],
    );
  }

  List<String> _getImages() {
    final mainImage = selectedVariant?.imagePath ?? product.displayImage;
    final variantImages =
        selectedVariant?.imagesPath ?? product.imagesPath;

    return [if (mainImage.isNotEmpty) mainImage, ...variantImages];
  }
}

class _BrandAndRatingRow extends StatelessWidget {
  const _BrandAndRatingRow({required this.product});

  final ProductDetail product;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 8.toH),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              '${context.l10n.brand_text} :',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.theme.primaryColor,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              product.brand?.name ?? '',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.theme.primaryColor,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _ActionsRow extends StatelessWidget {
  const _ActionsRow({
    required this.product,
    required this.selectedVariant,
    required this.displayPrice,
    required this.discountedPrice,
    required this.activeOffer,
  });

  final ProductDetail product;
  final ProductVariant? selectedVariant;
  final String displayPrice;
  final double? discountedPrice;
  final ProductOffer? activeOffer;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 8.toH),
    child: Row(
      children: [
        if (discountedPrice != null)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 4.toH),
            decoration: BoxDecoration(
              color: context.theme.primaryColor,
              borderRadius: BorderRadius.circular(4.toR),
            ),
            child: Text(
              '${activeOffer!.disscountPrice.toInt()}% ${context.l10n.discount_text}',
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        const Spacer(),
        CircleAvatar(
          backgroundColor: context.theme.cardColor,
          child: IconButton(
            icon: Icon(Icons.share, color: context.theme.primaryColor),
            onPressed: () {
              unawaited(
                ProductShareHelper.shareProduct(
                  context,
                  product: product,
                  selectedVariant: selectedVariant,
                  discountedPrice: discountedPrice,
                  displayPrice: displayPrice,
                  discountPercentage: activeOffer?.disscountPrice.toInt(),
                ),
              );
            },
          ),
        ),
        SizedBox(width: 8.toW),
        FavoriteButton(
          productId: product.id,
          size: 28.toW,
          product: core_product.Product(
            id: product.id,
            name: product.name,
            desc: product.desc,
            price: displayPrice,
            imagePath: selectedVariant?.imagePath ?? product.displayImage,
            imagesPath: product.imagesPath,
            offers: (selectedVariant?.offers ?? [])
                .map(
                  (o) => core_offer.Offer(
                    id: o.id,
                    start: o.start,
                    end: o.end,
                    productId: o.productId ?? 0,
                    createdAt: o.createdAt,
                    updatedAt: o.updatedAt,
                    discountPrice: o.disscountPrice,
                  ),
                )
                .toList(),
          ),
        ),
      ],
    ),
  );
}

class _NameAndPriceRow extends StatelessWidget {
  const _NameAndPriceRow({
    required this.product,
    required this.price,
    required this.discountedPrice,
  });

  final ProductDetail product;
  final double price;
  final double? discountedPrice;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 10.toH),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            product.name,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(width: 16.toW),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (discountedPrice != null) ...[
              Text(
                '${discountedPrice!.toStringAsFixed(0)} ${context.l10n.egp_text}',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.theme.primaryColor,
                ),
              ),
              Text(
                '${price.toStringAsFixed(0)} ${context.l10n.egp_text}',
                style: context.textTheme.bodySmall?.copyWith(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                ),
              ),
            ] else ...[
              Text(
                '${price.toStringAsFixed(0)} ${context.l10n.egp_text}',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.theme.primaryColor,
                ),
              ),
            ],
          ],
        ),
      ],
    ),
  );
}

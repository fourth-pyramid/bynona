import 'package:flutter/material.dart';

import '../../../../core/models/offer.dart' as core_offer;
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/favorite_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../model/product.dart' as core_product;
import '../../model/product_details_response.dart';
import 'product_image_carousel.dart';
import 'stars_widget.dart';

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
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    /// 1. Construction of image list
    final List<String> images = _getImages();

    /// 2. Price and Offer calculations
    final displayPrice = selectedVariant?.price ?? product.displayPrice;
    final price = double.tryParse(displayPrice) ?? 0;
    final activeOffer = selectedVariant?.offers?.firstOrNull;

    double? discountedPrice;
    if (activeOffer?.disscountPrice != null) {
      final discountPercentage = activeOffer!.disscountPrice.toDouble();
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
          localizations: localizations,
          theme: theme,
        ),

        /// 2. images
        ProductImageCarousel(images: images),

        /// 3. Brand and rating
        _BrandAndRatingRow(
          product: product,
          localizations: localizations,
          theme: theme,
        ),

        /// 4. name and price side by side
        _NameAndPriceRow(
          product: product,
          price: price,
          discountedPrice: discountedPrice,
          localizations: localizations,
          theme: theme,
        ),
      ],
    );
  }

  List<String> _getImages() {
    final String mainImage = selectedVariant?.imagePath ?? product.displayImage;
    final List<String> variantImages =
        selectedVariant?.imagesPath ?? product.imagesPath;

    return [if (mainImage.isNotEmpty) mainImage, ...variantImages];
  }
}

class _BrandAndRatingRow extends StatelessWidget {
  const _BrandAndRatingRow({
    required this.product,
    required this.localizations,
    required this.theme,
  });

  final ProductDetail product;
  final AppLocalizations localizations;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 8.toH),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              '${localizations.brand_text} :',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              product.brand?.name ?? '',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
            ),
            // CachedNetworkImage(
            //   imageUrl: product.brand?.imagePath ?? '',
            //   memCacheWidth: 50,
            //   width: 50.toW,
            //   fit: BoxFit.contain,
            // ),
          ],
        ),
        Row(
          children: [
            StarsWidget(rate: product.averageRating),
            const SizedBox(width: 6),
            Text(
              '(${product.reviewsCount})',
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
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
    required this.localizations,
    required this.theme,
  });

  final ProductDetail product;
  final ProductVariant? selectedVariant;
  final String displayPrice;
  final double? discountedPrice;
  final ProductOffer? activeOffer;
  final AppLocalizations localizations;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 8.toH),
    child: Row(
      children: [
        if (discountedPrice != null)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 4.toH),
            decoration: BoxDecoration(
              color: theme.primaryColor,
              borderRadius: BorderRadius.circular(4.toR),
            ),
            child: Text(
              '${activeOffer!.disscountPrice.toInt()}% ${localizations.discount_text}',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        const Spacer(),
        CircleAvatar(
          backgroundColor: theme.cardColor,
          child: IconButton(
            icon: Icon(Icons.share, color: theme.primaryColor),
            onPressed: () {},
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
    required this.localizations,
    required this.theme,
  });

  final ProductDetail product;
  final double price;
  final double? discountedPrice;
  final AppLocalizations localizations;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 10.toH),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            product.name,
            style: theme.textTheme.titleMedium?.copyWith(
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
                '${discountedPrice!.toStringAsFixed(0)} ${localizations.egp_text}',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.primaryColor,
                ),
              ),
              Text(
                '${price.toStringAsFixed(0)} ${localizations.egp_text}',
                style: theme.textTheme.bodySmall?.copyWith(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                ),
              ),
            ] else ...[
              Text(
                '${price.toStringAsFixed(0)} ${localizations.egp_text}',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.primaryColor,
                ),
              ),
            ],
          ],
        ),
      ],
    ),
  );
}

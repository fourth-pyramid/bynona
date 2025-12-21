import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/models/offer.dart' as core_offer;
import '../../../../core/models/product.dart' as core_product;
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/favorite_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../model/product_details_response.dart';
import 'product_image_carousel.dart';
import 'stars_widget.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({required this.product, super.key});

  final ProductDetail product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    /// Combine main image with sub-images
    final List<String> images = [
      if (product.imagePath.isNotEmpty) product.imagePath,
      ...product.imagesPath,
    ];
    final double price = double.tryParse(product.price) ?? 0;

    final activeOffer = product.offers.firstOrNull;

    double? discountedPrice;
    if (activeOffer?.disscountPrice != null) {
      final discountPercentage = activeOffer!.disscountPrice.toDouble();
      discountedPrice = price - (price * discountPercentage / 100);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// name
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 10.toH),
          child: Text(product.name, style: theme.textTheme.titleMedium),
        ),

        /// brand
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 8.toH),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// العلامة التجارية
              Row(
                children: [
                  Text(
                    localizations.brand_text,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 6),
                  CachedNetworkImage(
                    imageUrl: product.brand.imagePath,
                    memCacheWidth: 50,
                    width: 50.toW,
                    fit: BoxFit.contain,
                  ),
                ],
              ),

              /// تقييم المنتج + عدد الريفيوز
              Row(
                children: [
                  StarsWidget(rate: product.averageRating),
                  const SizedBox(width: 6),
                  Text(
                    '(${product.reviewsCount})',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        /// icons
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 8.toH),
          child: Row(
            children: [
              /// offer
              if (discountedPrice != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.toW,
                    vertical: 4.toH,
                  ),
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

              /// Share Button
              CircleAvatar(
                backgroundColor: theme.cardColor,
                child: IconButton(
                  icon: Icon(Icons.share, color: theme.primaryColor),
                  onPressed: () {},
                ),
              ),

              SizedBox(width: 8.toW),

              /// Favorite Button
              FavoriteButton(
                productId: product.id,
                size: 28.toW,
                product: core_product.Product(
                  id: product.id,
                  name: product.name,
                  desc: product.desc,
                  price: product.price,
                  imagePath: product.imagePath,
                  imagesPath: product.imagesPath,
                  offers: product.offers
                      .map(
                        (o) => core_offer.Offer(
                          id: o.id,
                          start: o.start,
                          end: o.end,
                          productId: o.productId,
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
        ),

        /// images
        ProductImageCarousel(images: images),

        /// price
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0.toW, vertical: 10.toH),
          child: Row(
            children: [
              if (discountedPrice != null) ...[
                Text(
                  '${discountedPrice.toStringAsFixed(0)} ${localizations.egp_text}',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
                SizedBox(width: 8.toW),
                Text(
                  '${price.toStringAsFixed(0)} ${localizations.egp_text}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    decoration: TextDecoration.lineThrough,
                    color: Colors.grey,
                  ),
                ),
              ] else ...[
                Text(
                  '${price.toStringAsFixed(0)} ${localizations.egp_text}',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../features/product/model/product.dart';
import '../../../l10n/app_localizations.dart';
import '../responsive_helper.dart';
import 'favorite_button.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    required this.id,
    required this.theme,
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.image,
    required this.description,
    required this.onTap,
    required this.product,
    this.discount,
    super.key,
  });

  final String title;
  final String price;
  final String oldPrice;
  final String image;
  final ThemeData theme;
  final String description;
  final VoidCallback onTap;
  final int? discount;
  final int id;
  final Product product;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Material(
      borderRadius: BorderRadius.circular(12.toR),
      shadowColor: Colors.black.withAlpha((0.05 * 255).toInt()),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.toR),
        onTap: onTap,
        splashColor: theme.primaryColor.withAlpha((0.15 * 255).toInt()),
        child: SizedBox(
          width: 165.toW,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(12.toR),
                    ),
                    child: CachedNetworkImage(
                      memCacheWidth: 165,
                      imageUrl: image,
                      width: double.infinity,
                      height: 140.toH,
                      fit: BoxFit.fitHeight,
                      errorWidget: (_, _, _) => const Icon(Icons.error),
                    ),
                  ),

                  /// Discount
                  if (discount != null)
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(
                          top: 8.toH,
                          start: 4.toW,
                        ),
                        child: Container(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 8.toW,
                            vertical: 4.toH,
                          ),
                          decoration: BoxDecoration(
                            color: theme.primaryColor,
                            borderRadius: BorderRadius.circular(8.toR),
                          ),
                          child: Text(
                            '%${discount!} ${localizations.discount_text}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                  /// Favorite Button
                  Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                        top: 8.toH,
                        end: 4.toW,
                      ),
                      child: Material(
                        shape: const CircleBorder(),
                        child: FavoriteButton(productId: id, product: product),
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 10.toW,
                  vertical: 2.toH,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    Row(
                      children: [
                        Text(
                          '$price${localizations.egp_text}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        if (oldPrice.isNotEmpty) ...[
                          SizedBox(width: 8.toW),
                          Text(
                            '$oldPrice${localizations.egp_text}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                              decorationThickness: 1.5,
                              decorationColor: Colors.red,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

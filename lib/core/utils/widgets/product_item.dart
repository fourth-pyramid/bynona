import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../responsive_helper.dart';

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
    required this.favoriteTap,
    this.discount,
    this.isFavorite = false,
    super.key,
  });

  final String title;
  final String price;
  final String oldPrice;
  final String image;
  final ThemeData theme;
  final String description;
  final VoidCallback onTap;
  final void Function() favoriteTap;
  final int? discount;
  final int id;
  final bool isFavorite;

  @override
  Widget build(BuildContext context) => Material(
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
                    // memCacheHeight: 140,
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
                  Positioned(
                    top: 8.toH,
                    right: 8.toW,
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
                        '%${discount!} خصم',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                /// Favorite Ripple
                Positioned(
                  top: 8.toH,
                  left: 8.toW,
                  child: Material(
                    // color: Colors.white.withAlpha((0.9 * 255).toInt()),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      splashColor: theme.primaryColor.withAlpha(
                        (0.2 * 255).toInt(),
                      ),
                      onTap: favoriteTap,
                      child: Padding(
                        padding: EdgeInsetsDirectional.all(6.toW),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          size: 20.toW,
                          color: isFavorite ? theme.primaryColor : null,
                        ),
                      ),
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
                        '$price جنيه',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      if (oldPrice.isNotEmpty) ...[
                        SizedBox(width: 8.toW),
                        Text(
                          '$oldPrice جنيه',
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

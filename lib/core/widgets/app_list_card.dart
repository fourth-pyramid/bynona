import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class AppListCard extends StatelessWidget {
  const AppListCard({
    required this.title,
    required this.image,
    required this.onTap,
    this.price,
    this.oldPrice,
    this.discount,
    this.priceLabel,
    this.discountLabel,
    this.favoriteButton,
    this.description,
    super.key,
  });

  final String title;
  final String image;
  final VoidCallback onTap;
  final String? price;
  final String? oldPrice;
  final int? discount;
  final String? priceLabel;
  final String? discountLabel;
  final Widget? favoriteButton;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(12.toR),
      shadowColor: Colors.black.withAlpha((0.05 * 255).toInt()),
      elevation: 2,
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
                      imageUrl: image,
                      width: double.infinity,
                      height: 140.toH,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) =>
                          const Center(child: Icon(Icons.error)),
                      placeholder: (context, url) => Container(
                        height: 140.toH,
                        color: theme.dividerColor.withAlpha(50),
                      ),
                    ),
                  ),

                  /// Favorite Button
                  if (favoriteButton != null)
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(
                          start: 4.toW,
                          top: 4.toH,
                        ),
                        child: favoriteButton,
                      ),
                    ),

                  /// Discount
                  if (discount != null)
                    Align(
                      alignment: AlignmentDirectional.topEnd,
                      child: Container(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: 14.toW,
                          vertical: 4.toH,
                        ),
                        decoration: BoxDecoration(
                          color: theme.primaryColor,
                          borderRadius: BorderRadiusDirectional.only(
                            bottomStart: Radius.circular(12.toR),
                            topEnd: Radius.circular(12.toR),
                          ),
                        ),
                        child: Text(
                          '%$discount ${discountLabel ?? ""}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              Padding(
                padding: EdgeInsetsDirectional.all(10.toW),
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
                    if (description != null) ...[
                      SizedBox(height: 2.toH),
                      Text(
                        description!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                    ],
                    SizedBox(height: 4.toH),
                    if (price != null)
                      Row(
                        children: [
                          Text(
                            '$price ${priceLabel ?? ""}',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.toSp,
                            ),
                          ),
                          if (oldPrice != null && oldPrice!.isNotEmpty) ...[
                            SizedBox(width: 8.toW),
                            Text(
                              '$oldPrice ${priceLabel ?? ""}',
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

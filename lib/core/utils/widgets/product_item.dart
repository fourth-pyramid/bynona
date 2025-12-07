import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../responsive_helper.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    required this.id,
    required this.maxLines,
    required this.theme,
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.image,
    required this.description,
    required this.onTap,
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
  final int maxLines;
  final int? discount;
  final int id;

  @override
  Widget build(BuildContext context) => Card(
    child: SizedBox(
      width: 155.toW,
      child: InkWell(
        borderRadius: BorderRadius.circular(12.toR),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 125.toH,
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl: image,
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                    maxWidthDiskCache: 400,
                    maxHeightDiskCache: 400,
                    memCacheHeight: 400,
                    memCacheWidth: 400,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.0.toW,
                    vertical: 4.0.toH,
                  ),
                  child: Row(
                    children: [
                      if (discount != null)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.0.toW,
                            vertical: 2.0.toH,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(6.toR),
                          ),
                          child: Text(
                            'خصم $discount%',
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      const Spacer(),
                      InkWell(
                        borderRadius: BorderRadius.circular(16.toR),
                        onTap: () {},
                        child: Icon(Icons.favorite_border, size: 22.toW),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            /// باقي التفاصيل + زرار
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.0.toW,
                  vertical: 8.0.toH,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // SizedBox(height: 3.toH),
                    // Text(
                    //   description,
                    //   style: theme.textTheme.labelSmall?.copyWith(
                    //     fontWeight: FontWeight.w400,
                    //   ),
                    //   maxLines: 1,
                    //   overflow: TextOverflow.ellipsis,
                    // ),
                    SizedBox(height: oldPrice.isNotEmpty ? 2.toH : 3.toH),
                    Text(
                      '$price جنيه',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    // oldPrice.isNotEmpty
                    //     ? Text(
                    //         '$oldPrice جنيه',
                    //         style: theme.textTheme.bodySmall?.copyWith(
                    //           fontWeight: FontWeight.w700,
                    //           color: Colors.grey.shade600,
                    //           decoration: TextDecoration.lineThrough,
                    //           decorationColor: Colors.red,
                    //           decorationThickness: 1.5,
                    //         ),
                    //       )
                    //     : const SizedBox.shrink(),
                    // const Spacer(),

                    // SizedBox(
                    //   height: 34.toH,
                    //   child: Center(
                    //     child: ElevatedButton.icon(
                    //       iconAlignment: IconAlignment.end,
                    //       onPressed: () {},
                    //       style: ElevatedButton.styleFrom(
                    //         backgroundColor: const Color(0xff515457),
                    //       ),
                    //       label: Text(
                    //         'أضف إلى العربة',
                    //         style: theme.textTheme.labelSmall?.copyWith(
                    //           color: Colors.white,
                    //           fontWeight: FontWeight.w400,
                    //         ),
                    //       ),
                    //       icon: Image.asset(
                    //         'assets/icons/cart_button.png',
                    //         width: 18.toW,
                    //         height: 18.toH,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

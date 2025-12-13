import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';

class CategoryListItem extends StatelessWidget {
  const CategoryListItem({
    required this.image,
    required this.title,
    required this.onTap,
    super.key,
  });

  final String image;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 8.toW,
        vertical: 4.toH,
      ),
      child: Material(
        borderRadius: BorderRadius.circular(12.toR),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.toR),
          child: Container(
            padding: EdgeInsetsDirectional.all(12.toW),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.toR),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 42.toW,
                  height: 42.toH,
                  child: CachedNetworkImage(
                    placeholder: (context, url) =>
                        const Center(child: CircularProgressIndicator()),
                    imageUrl: image,
                    errorWidget: (context, url, error) =>
                        Icon(Icons.error, color: theme.colorScheme.error),
                    height: 42.toH,
                    width: 42.toW,
                    fit: BoxFit.fitHeight,
                    memCacheHeight: 200,
                    memCacheWidth: 200,
                  ),
                ),
                SizedBox(width: 12.toW),
                Text(
                  title,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Icon(Icons.arrow_forward_ios, size: 20.toW),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

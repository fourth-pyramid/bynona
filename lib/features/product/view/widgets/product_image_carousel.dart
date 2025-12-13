import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_loading_indicator.dart';

class ProductImageCarousel extends StatefulWidget {
  const ProductImageCarousel({required this.images, super.key});

  final List<String> images;

  @override
  State<ProductImageCarousel> createState() => _ProductImageCarouselState();
}

class _ProductImageCarouselState extends State<ProductImageCarousel> {
  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasImages = widget.images.isNotEmpty;

    if (!hasImages) {
      return Container(
        color: Colors.grey[200],
        child: const Icon(Icons.image_not_supported, size: 80),
      );
    }

    return Column(
      children: [
        // Action buttons (Favorite and Share)
        CarouselSlider(
          options: CarouselOptions(
            height: 300.toH,
            viewportFraction: 1.0,
            enableInfiniteScroll: widget.images.length > 1,
            onPageChanged: (index, reason) {
              setState(() {
                _currentImageIndex = index;
              });
            },
          ),
          items: widget.images
              .map(
                (imageUrl) => CachedNetworkImage(
                  imageUrl: imageUrl,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => Center(
                    child: CustomLoadingIndicator(color: theme.primaryColor),
                  ),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.image_not_supported, size: 80),
                ),
              )
              .toList(),
        ),
        if (widget.images.length > 1)
          Padding(
            padding: EdgeInsets.only(top: 16.toH),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: widget.images
                  .asMap()
                  .entries
                  .map(
                    (entry) => Container(
                      width: 10.toW,
                      height: 10.toH,
                      margin: EdgeInsets.symmetric(horizontal: 4.toW),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentImageIndex == entry.key
                            ? theme.primaryColor
                            : Colors.grey.shade800,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
      ],
    );
  }
}

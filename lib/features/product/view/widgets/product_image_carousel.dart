import 'dart:async';

import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class ProductImageCarousel extends StatefulWidget {
  const ProductImageCarousel({required this.images, super.key});

  final List<String> images;

  @override
  State<ProductImageCarousel> createState() => _ProductImageCarouselState();
}

class _ProductImageCarouselState extends State<ProductImageCarousel> {
  final ValueNotifier<int> _currentImageIndexNotifier = ValueNotifier<int>(0);
  final CarouselSliderController _carouselController =
      CarouselSliderController();

  @override
  void dispose() {
    _currentImageIndexNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (widget.images.isEmpty) {
      return Container(
        height: 250.toH,
        color: Colors.grey[200],
        child: const Icon(Icons.image_not_supported, size: 80),
      );
    }

    return Column(
      children: [
        /// الصورة الكبيرة
        CarouselSlider(
          carouselController: _carouselController,
          options: CarouselOptions(
            height: 260.toH,
            viewportFraction: 1,
            enableInfiniteScroll: widget.images.length > 1,
            onPageChanged: (index, reason) {
              _currentImageIndexNotifier.value = index;
            },
          ),
          items: widget.images
              .map(
                (imageUrl) => CachedNetworkImage(
                  imageUrl: imageUrl,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  memCacheHeight: 260,
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.image_not_supported),
                ),
              )
              .toList(),
        ),

        /// الصور الصغيرة (Thumbnails)
        if (widget.images.length > 1) ...[
          SizedBox(height: 12.toH),
          ValueListenableBuilder<int>(
            valueListenable: _currentImageIndexNotifier,
            builder: (context, currentImageIndex, _) => Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(widget.images.length, (index) {
                  final isSelected = currentImageIndex == index;

                  return GestureDetector(
                    onTap: () {
                      unawaited(_carouselController.animateToPage(index));
                      _currentImageIndexNotifier.value = index;
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.toW),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: EdgeInsets.all(2.toW),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.toR),
                          border: Border.all(
                            color: isSelected
                                ? theme.primaryColor
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6.toR),
                          child: CachedNetworkImage(
                            imageUrl: widget.images[index],
                            width: 60.toW,
                            height: 60.toH,
                            memCacheHeight: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../banner/view_model/banner_cubit.dart';
import '../banner/view_model/banner_state.dart';

class SliderWidget extends StatelessWidget {
  const SliderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<BannerCubit, BannerState>(
      builder: (context, state) {
        if (state.status == BannerStatus.loading) {
          return SizedBox(
            height: 150.toH,
            child: const Center(child: CustomLoadingIndicator()),
          );
        }

        if (state.status == BannerStatus.success) {
          final banners = state.banners;
          if (banners.isEmpty) {
            return const SizedBox.shrink();
          }

          return Padding(
            padding: EdgeInsetsDirectional.only(top: 10.0.toH),
            child: CarouselSlider(
              options: CarouselOptions(
                height: 150.toH,
                autoPlay: true,
                enlargeCenterPage: true,
                autoPlayInterval: const Duration(seconds: 3),
                viewportFraction: 0.82,
              ),
              items: banners
                  .map(
                    (banner) => Container(
                      margin: EdgeInsetsDirectional.symmetric(
                        horizontal: 5.toW,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12.toR),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CachedNetworkImage(
                              memCacheHeight: 250,
                              imageUrl: banner.imagePath,
                              fit: BoxFit.cover,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withAlpha((0.8 * 255).toInt()),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(12.toW),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    banner.title,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                  ),
                                  SizedBox(height: 4.toH),
                                  Text(
                                    banner.desc,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white,
                                    ),
                                    maxLines: 2,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/custom_loading_indicator.dart';
import '../../viewmodels/home_cubit.dart';
import '../../viewmodels/home_state.dart';

class HomeBannerSlider extends StatelessWidget {
  const HomeBannerSlider({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<HomeCubit, HomeState>(
    buildWhen: (previous, current) =>
        previous.bannerStatus != current.bannerStatus ||
        previous.banners != current.banners,
    builder: (context, state) {
      if (state.bannerStatus == RequestStatus.loading) {
        return SizedBox(
          height: 150.h,
          child: Center(
            child: CustomLoadingIndicator(
              color: Theme.of(context).primaryColor,
            ),
          ),
        );
      }

      if (state.bannerStatus == RequestStatus.failure) {
        return SizedBox(
          height: 150.h,
          child: Center(
            child: Text(
              state.errorMessage ?? 'Failed to load banners',
              style: TextStyle(color: Colors.red, fontSize: 12.sp),
            ),
          ),
        );
      }

      if (state.bannerStatus == RequestStatus.success &&
          state.banners.isNotEmpty) {
        return Padding(
          padding: EdgeInsetsDirectional.only(top: 10.0.h),
          child: CarouselSlider(
            options: CarouselOptions(
              height: 150.h,
              autoPlay: true,
              enlargeCenterPage: true,
              autoPlayInterval: const Duration(seconds: 3),
              viewportFraction: 0.82,
            ),
            items: state.banners
                .map(
                  (banner) => Container(
                    margin: EdgeInsetsDirectional.symmetric(horizontal: 5.w),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CachedNetworkImage(
                            memCacheHeight: 250,
                            imageUrl: banner.imagePath,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Center(
                              child: CustomLoadingIndicator(
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.8),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(12.w),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  banner.title,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  banner.desc,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: Colors.white),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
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

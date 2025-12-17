// ignore_for_file: avoid_dynamic_calls

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/service/dio_helper.dart';
import '../../../core/utils/responsive_helper.dart';

class BannerData {
  BannerData({
    required this.id,
    required this.image,
    required this.title,
    required this.desc,
    required this.imagePath,
  });

  factory BannerData.fromJson(Map<String, dynamic> json) => BannerData(
    id: json['id'],
    image: json['image'],
    title: json['title'] ?? '',
    desc: json['desc'] ?? '',
    imagePath: json['image_path'],
  );

  final int id;
  final String image;
  final String title;
  final String desc;
  final String imagePath;
}

class SliderWidget extends StatefulWidget {
  const SliderWidget({super.key});

  @override
  State<SliderWidget> createState() => _SliderWidgetState();
}

class _SliderWidgetState extends State<SliderWidget> {
  List<BannerData> banners = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadBanners();
  }

  Future<void> _loadBanners() async {
    try {
      final response = await DioHelper.getData(url: 'banners');

      if (response.data['success']) {
        final List<dynamic> bannerList = response.data['data']['data'];
        setState(() {
          banners = bannerList
              .map((json) => BannerData.fromJson(json))
              .toList();
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = response.data['message'] ?? 'Failed to load banners';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  /// Skeleton fake items
  List<BannerData> get _skeletonBanners => List.generate(
    3,
    (index) => BannerData(
      id: index,
      image: '',
      title: 'Loading title',
      desc: 'Loading description',
      imagePath: '',
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (errorMessage.isNotEmpty) {
      return SizedBox(
        height: 150.toH,
        child: Center(child: Text('Error: $errorMessage')),
      );
    }

    final data = isLoading ? _skeletonBanners : banners;

    return Padding(
      padding: EdgeInsetsDirectional.only(top: 10.0.toH),
      child: Skeletonizer(
        enabled: isLoading,
        child: CarouselSlider(
          options: CarouselOptions(
            height: 150.toH,
            autoPlay: !isLoading,
            enlargeCenterPage: true,
            autoPlayInterval: const Duration(seconds: 3),
            viewportFraction: 0.82,
          ),
          items: data
              .map(
                (banner) => Container(
                  margin: EdgeInsetsDirectional.symmetric(horizontal: 5.toW),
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
      ),
    );
  }
}

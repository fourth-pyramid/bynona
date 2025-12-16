// ignore_for_file: avoid_dynamic_calls

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../core/service/dio_helper.dart';
import '../../../core/utils/responsive_helper.dart';

// Model class for banner data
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (isLoading) {
      return Padding(
        padding: EdgeInsetsDirectional.only(top: 10.0.toH),
        child: SizedBox(
          height: 150.toH,
          child: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Padding(
        padding: EdgeInsetsDirectional.only(top: 10.0.toH),
        child: SizedBox(
          height: 150.toH,
          child: Center(child: Text('Error: $errorMessage')),
        ),
      );
    }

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
              (banner) => Builder(
                builder: (BuildContext context) => Container(
                  margin: EdgeInsetsDirectional.symmetric(horizontal: 5.toW),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.toR),
                    image: DecorationImage(
                      image: NetworkImage(banner.imagePath.trim()),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.toR),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withAlpha((0.7 * 255).toInt()),
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(12.toR),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            banner.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: Colors.white,
                              fontSize: 14.toSp,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  offset: Offset(1.toW, 1.toH),
                                  blurRadius: 3,
                                  color: Colors.black.withAlpha(
                                    (0.8 * 255).toInt(),
                                  ),
                                ),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4.toH),
                          Text(
                            banner.desc,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              fontSize: 10.toSp,
                              shadows: [
                                Shadow(
                                  offset: Offset(1.toW, 1.toH),
                                  blurRadius: 2,
                                  color: Colors.black.withAlpha(
                                    (0.8 * 255).toInt(),
                                  ),
                                ),
                              ],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/favorite/cubit/favorite_cubit.dart';
import '../../../core/service/auth_service.dart';
import '../../../core/service/service_locator.dart';
import '../../../core/utils/functions/show_login_dialog.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../core/utils/widgets/search_text_field.dart';
import '../view_model/product_cubit.dart';
import '../view_model/product_state.dart';
import 'widgets/product_color_section.dart';
import 'widgets/product_description_section.dart';
import 'widgets/product_image_carousel.dart';
import '../../../core/models/product.dart' as core_product;
import '../../../core/models/offer.dart' as core_offer;

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({required this.productId, super.key});

  final int productId;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        getIt<ProductCubit>()..fetchProduct(productId: productId),
    child: const _ProductDetailsContent(),
  );
}

class _ProductDetailsContent extends StatefulWidget {
  const _ProductDetailsContent();

  @override
  State<_ProductDetailsContent> createState() => _ProductDetailsContentState();
}

class _ProductDetailsContentState extends State<_ProductDetailsContent> {
  String? _selectedColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: SearchTextField(theme: theme)),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state.status == ProductStatus.loading) {
            return Center(
              child: CustomLoadingIndicator(color: theme.primaryColor),
            );
          }

          if (state.status == ProductStatus.failure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 80.toW, color: Colors.red),
                  SizedBox(height: 16.toH),
                  Text('حدث خطأ', style: theme.textTheme.titleLarge),
                  SizedBox(height: 8.toH),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32.toW),
                    child: Text(
                      state.errorMessage ?? 'فشل تحميل المنتج',
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 24.toH),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('العودة'),
                  ),
                ],
              ),
            );
          }

          if (state.status == ProductStatus.success && state.product != null) {
            final product = state.product!.data;

            /// Combine main image with sub-images
            final List<String> images = [
              if (product.imagePath.isNotEmpty) product.imagePath,
              ...product.imagesPath,
            ];
            final double price = double.tryParse(product.price) ?? 0;

            final activeOffer = product.offers.firstOrNull;

            double? discountedPrice;
            if (activeOffer?.disscountPrice != null) {
              final discountPercentage = activeOffer!.disscountPrice.toDouble();
              discountedPrice = price - (price * discountPercentage / 100);
            }

            return CustomScrollView(
              slivers: [
                // Product Details
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// brand
                      ...[
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.toW,
                            vertical: 8.toH,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'العلامه التجاريه : ${product.brand.name}',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: theme.primaryColor,
                                ),
                              ),

                              CachedNetworkImage(
                                imageUrl: product.brand.imagePath,
                                width: 50.toW,
                                fit: BoxFit.contain,
                              ),
                            ],
                          ),
                        ),
                      ],

                      /// name
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.toW),
                        child: Text(
                          product.name,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),

                      /// icons
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.toW,
                          vertical: 8.toH,
                        ),
                        child: Row(
                          children: [
                            /// offer
                            if (discountedPrice != null)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.toW,
                                  vertical: 4.toH,
                                ),
                                decoration: BoxDecoration(
                                  color: theme.primaryColor,
                                  borderRadius: BorderRadius.circular(4.toR),
                                ),
                                child: Text(
                                  '${activeOffer!.disscountPrice.toInt()}% خصم',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            const Spacer(),

                            /// Share Button
                            CircleAvatar(
                              backgroundColor: theme.cardColor,
                              child: IconButton(
                                icon: Icon(
                                  Icons.share,
                                  color: theme.primaryColor,
                                ),
                                onPressed: () {},
                              ),
                            ),

                            SizedBox(width: 8.toW),

                            /// Favorite Button
                            BlocBuilder<FavoriteCubit, FavoriteState>(
                              bloc: getIt<FavoriteCubit>(),
                              builder: (context, state) {
                                final isFavorite = getIt<FavoriteCubit>()
                                    .isFavorite(product.id);
                                return CircleAvatar(
                                  backgroundColor: theme.cardColor,
                                  child: IconButton(
                                    icon: Icon(
                                      isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: isFavorite
                                          ? Colors.red
                                          : theme.primaryColor,
                                    ),
                                    onPressed: () {
                                      if (getIt<AuthService>().isLoggedIn) {
                                        final coreProduct =
                                            core_product.Product(
                                              id: product.id,
                                              name: product.name,
                                              desc: product.desc,
                                              price: product.price,
                                              imagePath: product.imagePath,
                                              imagesPath: product.imagesPath,
                                              offers: product.offers
                                                  .map(
                                                    (o) => core_offer.Offer(
                                                      id: o.id,
                                                      start: o.start,
                                                      end: o.end,
                                                      productId: o.productId,
                                                      createdAt: o.createdAt,
                                                      updatedAt: o.updatedAt,
                                                      title: o.title,
                                                      desc: o.desc,
                                                      discountPrice:
                                                          o.disscountPrice,
                                                    ),
                                                  )
                                                  .toList(),
                                            );
                                        getIt<FavoriteCubit>().addFavorite(
                                          productId: product.id,
                                          product: coreProduct,
                                        );
                                      } else {
                                        showLoginDialog(context);
                                      }
                                    },
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),

                      /// images
                      ProductImageCarousel(images: images),

                      /// price
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.0.toW,
                          vertical: 10.toH,
                        ),
                        child: Row(
                          children: [
                            if (discountedPrice != null) ...[
                              Text(
                                '${discountedPrice.toStringAsFixed(0)} ج.م',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: theme.primaryColor,
                                ),
                              ),
                              SizedBox(width: 8.toW),
                              Text(
                                '${price.toStringAsFixed(0)} ج.م',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                ),
                              ),
                            ] else ...[
                              Text(
                                '${price.toStringAsFixed(0)} ج.م',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: theme.primaryColor,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      /// Description
                      if (product.desc.isNotEmpty) ...[
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0.toW),
                          child: ProductDescriptionSection(
                            description: product.desc,
                          ),
                        ),
                      ],

                      /// Color Picker
                      if (product.properties.color.isNotEmpty) ...[
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.0.toW,
                            vertical: 10.toH,
                          ),
                          child: ProductColorSection(
                            colors: product.properties.color,
                            selectedColor: _selectedColor,
                            onColorSelected: (color) {
                              setState(() {
                                _selectedColor = color;
                              });
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            );
          }

          return const Center(child: Text('لا توجد بيانات'));
        },
      ),
      bottomNavigationBar: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state.status == ProductStatus.success && state.product != null) {
            return Container(
              padding: EdgeInsets.symmetric(
                horizontal: 16.toW,
                vertical: 8.toH,
              ),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha((0.1 * 255).toInt()),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: CustomButton(
                  text: const Text('إضافة إلى السلة'),
                  onPressed: () {},
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

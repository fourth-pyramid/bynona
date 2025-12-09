import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/service/service_locator.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../view_model/product_cubit.dart';
import '../view_model/product_state.dart';
import 'widgets/product_brand_section.dart';
import 'widgets/product_categories_section.dart';
import 'widgets/product_color_section.dart';
import 'widgets/product_description_section.dart';
import 'widgets/product_image_carousel.dart';
import 'widgets/product_info_section.dart';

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
      backgroundColor: theme.scaffoldBackgroundColor,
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
            if (product == null) {
              return const Center(child: Text('لا توجد بيانات'));
            }

            final images = product.imagesPath ?? [];
            final double price = double.tryParse(product.price ?? '0') ?? 0;

            return CustomScrollView(
              slivers: [
                // App Bar with Image Carousel
                SliverAppBar(
                  expandedHeight: 350.toH,
                  pinned: true,
                  backgroundColor: theme.scaffoldBackgroundColor,
                  leading: IconButton(
                    icon: Container(
                      padding: EdgeInsets.all(8.toW),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back, color: Colors.black),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  actions: [
                    IconButton(
                      icon: Container(
                        padding: EdgeInsets.all(8.toW),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.favorite_border,
                          color: Colors.black,
                        ),
                      ),
                      onPressed: () {
                        // TODO: Add to favorites
                      },
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: ProductImageCarousel(images: images),
                  ),
                ),

                // Product Details
                SliverToBoxAdapter(
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.scaffoldBackgroundColor,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24.toR),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.toW),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Product Info (Name, Price, Stock)
                          ProductInfoSection(
                            name: product.name ?? 'اسم المنتج',
                            price: price,
                            stock: product.stock ?? 0,
                            minQuantity: product.minQuantity ?? 1,
                          ),
                          SizedBox(height: 24.toH),

                          // Description
                          if (product.desc != null &&
                              product.desc!.isNotEmpty) ...[
                            ProductDescriptionSection(
                              description: product.desc!,
                            ),
                            SizedBox(height: 24.toH),
                          ],

                          // Brand
                          if (product.brand != null) ...[
                            ProductBrandSection(brand: product.brand!),
                            SizedBox(height: 24.toH),
                          ],

                          // Categories
                          if (product.categories != null &&
                              product.categories!.isNotEmpty) ...[
                            ProductCategoriesSection(
                              categories: product.categories!,
                            ),
                            SizedBox(height: 24.toH),
                          ],

                          // Color Picker
                          if (product.properties?.color != null &&
                              product.properties!.color!.isNotEmpty) ...[
                            ProductColorSection(
                              colors: product.properties!.color!,
                              selectedColor: _selectedColor,
                              onColorSelected: (color) {
                                setState(() {
                                  _selectedColor = color;
                                });
                              },
                            ),
                            SizedBox(height: 80.toH),
                          ],
                        ],
                      ),
                    ),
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
              padding: EdgeInsets.all(16.toW),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Add to cart functionality
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('سيتم إضافة وظيفة السلة قريباً'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primaryColor,
                    padding: EdgeInsets.symmetric(vertical: 16.toH),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.toR),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_cart, color: Colors.white),
                      SizedBox(width: 8.toW),
                      Text(
                        'إضافة إلى السلة',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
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

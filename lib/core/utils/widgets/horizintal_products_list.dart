import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../features/product/model/product.dart';
import '../../../features/product/model/product_summary.dart';
import '../../../features/product/view/product_details_view.dart';
import '../aspect_ratio_calculator.dart';
import '../navigation_helper.dart';
import '../responsive_helper.dart';

import '../../models/offer.dart';
import 'product_item.dart';

class HorizontalProductsList<T> extends StatelessWidget {
  const HorizontalProductsList({
    required this.theme,
    required this.products,
    required this.isLoading,
    required this.isError,
    required this.extractProductSummary,
    this.errorMessage,
    this.maxItems = 5,
    super.key,
  });

  final ThemeData theme;
  final List<T> products;
  final bool isLoading;
  final bool isError;
  final String? errorMessage;
  final int maxItems;
  final ProductSummary Function(T) extractProductSummary;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final height = itemHeightCalculator(constraints);

      if (isLoading) {
        return SizedBox(
          height: height,
          child: Skeletonizer(
            ignoreContainers: true,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsetsDirectional.symmetric(horizontal: 8.toW),
              itemCount: 4,
              itemBuilder: (context, index) => ProductItem(
                title: 'Loading Product Name',
                price: '99.99',
                oldPrice: '129.99',
                description: 'Loading product description',
                image: '',
                theme: theme,
                onTap: () {},
                discount: 20,
                id: 0,

                product: Product(
                  id: 0,
                  name: '',
                  desc: '',
                  price: '',
                  imagePath: '',
                  imagesPath: [],
                  offers: [],
                ),
              ),
            ),
          ),
        );
      } else if (isError) {
        return SizedBox(
          height: height,
          child: Center(child: Text(errorMessage ?? 'Error')),
        );
      } else if (products.isEmpty) {
        return SizedBox(
          height: height,
          child: Center(
            child: Text('لا توجد منتجات', style: theme.textTheme.bodyMedium),
          ),
        );
      }

      return SizedBox(
        height: height,
        child: ListView.separated(
          separatorBuilder: (context, index) => const SizedBox(width: 6),
          scrollDirection: Axis.horizontal,

          itemBuilder: (context, index) {
            final productData = extractProductSummary(products[index]);
            final double price = double.parse(productData.price);
            double finalPrice = price;
            String oldPrice = '';
            int? discount;

            if (productData.offers.isNotEmpty) {
              final offer = productData.offers.first;
              discount = offer.discountPrice;
              oldPrice = price.toStringAsFixed(0);
              finalPrice = price - (price * discount / 100);
            }

            return ProductItem(
              title: productData.name,
              price: finalPrice.toStringAsFixed(0),
              oldPrice: oldPrice,
              description: productData.description,
              image: productData.imagePath,
              theme: theme,
              onTap: () {
                navigateWithTransition(
                  context,
                  ProductDetailsView(productId: productData.id),
                );
              },
              discount: discount,
              id: productData.id,
              product: Product(
                id: productData.id,
                name: productData.name,
                desc: productData.description,
                price: productData.price,
                imagePath: productData.imagePath,
                imagesPath: [],
                offers: productData.offers
                    .map(
                      (o) => Offer(
                        id: 0,
                        start: '',
                        end: '',
                        productId: productData.id,
                        createdAt: '',
                        updatedAt: '',
                        // title: '',
                        // desc: '',
                        discountPrice: o.discountPrice.toDouble(),
                      ),
                    )
                    .toList(),
              ),
            );
          },
          itemCount: products.length > maxItems ? maxItems : products.length,
        ),
      );
    },
  );
}

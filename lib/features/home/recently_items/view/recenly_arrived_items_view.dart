import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/product_item.dart';
import '../view_model/recently_items_cubit.dart';
import '../view_model/recently_items_state.dart';

class RecentlyArrivedItems extends StatelessWidget {
  const RecentlyArrivedItems({required this.theme, super.key});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    // حساب ارتفاع ProductItem ديناميكي
    final imageHeight = 80.toH;
    final titleHeight = 40.toH;
    final descriptionHeight = 30.toH;
    final priceHeight = 20.toH;
    final buttonHeight = 34.toH;
    final verticalPadding = 16.toH;
    final gap = 30.toH;

    final productItemHeight =
        imageHeight +
        titleHeight +
        descriptionHeight +
        priceHeight +
        buttonHeight +
        verticalPadding +
        gap;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.toH),
      child: BlocBuilder<RecentlyItemsCubit, RecentlyItemsState>(
        builder: (context, state) {
          if (state.status == RecentlyItemsStatus.loading) {
            return SizedBox(
              height: productItemHeight,
              child: Skeletonizer(
                ignoreContainers: true,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 8.toW),
                  itemCount: 4,
                  itemBuilder: (context, index) => ProductItem(
                    title: 'Loading Product Name',
                    price: '99.99',
                    oldPrice: '129.99',
                    description: 'Loading product description',
                    image: '',
                    theme: theme,
                    onTap: () {},
                    maxLines: 2,
                    discount: 20,
                  ),
                ),
              ),
            );
          } else if (state.status == RecentlyItemsStatus.success) {
            return SizedBox(
              height: productItemHeight,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 8.toW),
                itemBuilder: (context, index) {
                  final product = state.products[index];
                  final double price = double.parse(product.price);
                  double finalPrice = price;
                  String oldPrice = '';
                  int? discount;
                  if (product.offers.isNotEmpty) {
                    final offer = product.offers.first;
                    discount = offer.discountPrice;
                    oldPrice = price.toStringAsFixed(2);
                    finalPrice = price - (price * discount / 100);
                  }

                  return ProductItem(
                    title: product.name,
                    price: finalPrice.toStringAsFixed(2),
                    oldPrice: oldPrice,
                    description: product.desc,
                    image: product.imagePath,
                    theme: theme,
                    onTap: () {},
                    maxLines: 2,
                    discount: discount,
                  );
                },
                itemCount: state.products.length > 10
                    ? 10
                    : state.products.length,
              ),
            );
          } else if (state.status == RecentlyItemsStatus.failure) {
            return SizedBox(
              height: productItemHeight,
              child: Center(child: Text(state.errorMessage ?? 'Error')),
            );
          }

          return SizedBox(height: productItemHeight);
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/utils/aspect_ratio_calculator.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/product_item.dart';
import '../view_model/recently_items_cubit.dart';
import '../view_model/recently_items_state.dart';

class RecentlyArrivedItems extends StatelessWidget {
  const RecentlyArrivedItems({required this.theme, super.key});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final height = itemHeightCalculator(constraints);

      return BlocBuilder<RecentlyItemsCubit, RecentlyItemsState>(
        builder: (context, state) {
          if (state.status == RecentlyItemsStatus.loading) {
            return SizedBox(
              height: height,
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
                    id: 0,
                  ),
                ),
              ),
            );
          } else if (state.status == RecentlyItemsStatus.success) {
            return SizedBox(
              height: height,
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
                    oldPrice = price.toStringAsFixed(0);
                    finalPrice = price - (price * discount / 100);
                  }

                  return ProductItem(
                    title: product.name,
                    price: finalPrice.toStringAsFixed(0),
                    oldPrice: oldPrice,
                    description: product.desc,
                    image: product.imagePath,
                    theme: theme,
                    onTap: () {},
                    maxLines: 2,
                    discount: discount,
                    id: product.id,
                  );
                },
                itemCount: state.products.length > 5
                    ? 5
                    : state.products.length,
              ),
            );
          } else if (state.status == RecentlyItemsStatus.failure) {
            return SizedBox(
              height: height,
              child: Center(child: Text(state.errorMessage ?? 'Error')),
            );
          }

          return SizedBox(height: height);
        },
      );
    },
  );
}

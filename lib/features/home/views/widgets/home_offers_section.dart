import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/app_sliver_list.dart';
import 'package:bynona/core/widgets/favorite_button.dart';
import 'package:bynona/features/category_items/services/category_items_service.dart';
import 'package:bynona/features/category_items/views/category_items_view.dart';
import 'package:bynona/features/home/viewmodels/home_cubit.dart';
import 'package:bynona/features/home/viewmodels/home_state.dart';
import 'package:bynona/features/product/model/product.dart';
import 'package:bynona/features/product/model/product_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeOffersSection extends StatelessWidget {
  const HomeOffersSection({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<HomeCubit, HomeState>(
    buildWhen: (previous, current) =>
        previous.offersStatus != current.offersStatus ||
        previous.offerProducts != current.offerProducts,
    builder: (context, state) {
      if (state.offerProducts.isEmpty &&
          state.offersStatus != RequestStatus.loading) {
        return const SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            context,
            title: context.l10n.offers_discount_text,
            onTap: () {
              unawaited(
                navigateWithTransition<void>(
                  context,
                  const CategoryItemsView(fetchType: ItemFetchType.offers),
                ),
              );
            },
          ),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 8.toW),
            child: AppSliverList<Product>(
              theme: context.theme,
              products: state.offerProducts,
              isLoading: state.offersStatus == RequestStatus.loading,
              isError: state.offersStatus == RequestStatus.failure,
              errorMessage: state.errorMessage,
              extractProductSummary: _extractProductSummary,
              favoriteButtonBuilder: (product) =>
                  FavoriteButton(productId: product.id, product: product),
            ),
          ),
        ],
      );
    },
  );

  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    required VoidCallback onTap,
  }) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w900,
          ),
        ),
        TextButton(onPressed: onTap, child: Text(context.l10n.view_all_text)),
      ],
    ),
  );

  ProductSummary _extractProductSummary(Product product) => ProductSummary(
    id: product.id,
    name: product.name,
    price: product.displayPrice,
    description: product.desc,
    imagePath: product.displayImage,
    offers: (product.offers ?? [])
        .map((offer) => BaseOffer(discountPrice: offer.discountPrice.toInt()))
        .toList(),
  );
}

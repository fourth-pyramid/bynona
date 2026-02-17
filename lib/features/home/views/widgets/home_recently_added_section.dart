import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/app_sliver_list.dart';
import '../../../../core/widgets/favorite_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../product/model/product.dart';
import '../../../product/model/product_summary.dart';
import '../../viewmodels/home_cubit.dart';
import '../../viewmodels/home_state.dart';

class HomeRecentlyAddedSection extends StatelessWidget {
  const HomeRecentlyAddedSection({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.recentlyStatus != current.recentlyStatus ||
          previous.recentlyProducts != current.recentlyProducts,
      builder: (context, state) {
        if (state.recentlyProducts.isEmpty &&
            state.recentlyStatus != RequestStatus.loading) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Text(
                localizations.recently_arrived_text,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
              child: AppSliverList<Product>(
                theme: Theme.of(context),
                products: state.recentlyProducts,
                isLoading: state.recentlyStatus == RequestStatus.loading,
                isError: state.recentlyStatus == RequestStatus.failure,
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
  }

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

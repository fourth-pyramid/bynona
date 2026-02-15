import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/navigation_helper.dart';
import '../../../../core/widgets/app_sliver_list.dart';
import '../../../../core/widgets/favorite_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../category_items/services/category_items_service.dart';
import '../../../category_items/views/category_items_view.dart';
import '../../../product/model/product.dart';
import '../../../product/model/product_summary.dart';
import '../../viewmodels/home_cubit.dart';
import '../../viewmodels/home_state.dart';

class HomeOffersSection extends StatelessWidget {
  const HomeOffersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.offersStatus != current.offersStatus ||
          previous.offerProducts != current.offerProducts,
      builder: (context, state) {
        if (state.offerProducts.isEmpty) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: EdgeInsetsDirectional.symmetric(
            vertical: 5.0.h,
            horizontal: 6.0.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader(
                context,
                title: localizations.offers_discount_text,
                onTap: () => navigateWithTransition(
                  context,
                  const CategoryItemsView(fetchType: ItemFetchType.offers),
                ),
              ),
              AppSliverList<Product>(
                theme: Theme.of(context),
                products: state.offerProducts,
                isLoading: state.offersStatus == RequestStatus.loading,
                isError: state.offersStatus == RequestStatus.failure,
                errorMessage: state.errorMessage,
                extractProductSummary: _extractProductSummary,
                favoriteButtonBuilder: (product) =>
                    FavoriteButton(productId: product.id, product: product),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    required VoidCallback onTap,
  }) => Padding(
    padding: EdgeInsetsDirectional.only(start: 16.0.w, end: 10.0.w),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
        ),
        TextButton(
          onPressed: onTap,
          child: const Text('عرض المزيد'), // Should use localization
        ),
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

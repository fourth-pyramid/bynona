import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/widgets/app_grid_card.dart';
import '../../../../core/widgets/app_sliver_grid.dart';
import '../../../../core/widgets/custom_loading_indicator.dart';
import '../../../../core/widgets/product_grid_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../product/model/product.dart';
import '../../viewmodels/home_cubit.dart';
import '../../viewmodels/home_state.dart';

class HomeAllProductsSection extends StatelessWidget {
  const HomeAllProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.allProductsStatus != current.allProductsStatus ||
          previous.allProductsPaginationStatus !=
              current.allProductsPaginationStatus ||
          previous.allProducts != current.allProducts ||
          previous.hasReachedMax != current.hasReachedMax,
      builder: (context, state) => SliverMainAxisGroup(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Text(
                localizations.all_products_text,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ),
          AppSliverGrid<Product>(
            items: state.allProducts,
            isLoading: state.allProductsStatus == RequestStatus.loading,
            isError: state.allProductsStatus == RequestStatus.failure,
            errorMessage: state.errorMessage,
            itemBuilder: (context, product, index) =>
                ProductGridCard(product: product),
            loadingBuilder: (context, index) => Skeletonizer(
              child: AppGridCard(
                title: 'Loading Product Name...',
                image: '',
                price: '000',
                priceLabel: localizations.egp_text,
                onTap: () {},
              ),
            ),
          ),
          if (state.allProductsPaginationStatus == RequestStatus.loading &&
              !state.hasReachedMax)
            SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(vertical: 18.h),
                  child: CustomLoadingIndicator(
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

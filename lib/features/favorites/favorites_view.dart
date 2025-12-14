import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/favorite/cubit/favorite_cubit.dart';
import '../../core/models/product.dart';
import '../../core/service/service_locator.dart';
import '../../core/utils/navigation_helper.dart';
import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/product_data_model.dart';
import '../../core/utils/widgets/vertical_products_grid.dart';
import '../product/view/product_details_view.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('المفضله')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4.0, 8.0, 4.0, 12),
          child: Column(
            children: [
              BlocProvider.value(
                value: getIt<FavoriteCubit>(),
                child: BlocBuilder<FavoriteCubit, FavoriteState>(
                  builder: (context, state) {
                    final List<Product> products = state is FavoriteLoaded
                        ? state.favoriteProducts
                        : state is FavoriteSuccess
                        ? state.favoriteProducts
                        : [];

                    final isLoading = state is FavoriteLoading;
                    final isError = state is FavoriteError;

                    return VerticalProductsGrid<Product>(
                      emptyWidget: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.favorite_border_outlined,
                              size: 64.toW,
                              color: theme.colorScheme.primary,
                            ),
                            SizedBox(height: 16.toH),
                            Text(
                              'لا يوجد منتجات في المفضلة',
                              style: theme.textTheme.titleMedium,
                            ),
                            SizedBox(height: 8.toH),
                            Text(
                              'المنتجات التي تضيفها إلى مفضلتك ستظهر هنا',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      theme: theme,
                      products: products,
                      isLoading: isLoading,
                      isError: isError,
                      errorMessage: state is FavoriteError
                          ? state.message
                          : null,
                      extractProductData: _extractProductData,
                      onProductTap: (product) => navigateWithTransition(
                        context,
                        ProductDetailsView(productId: product.id),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ProductData _extractProductData(Product product) => ProductData(
    id: product.id,
    name: product.name,
    price: product.price,
    description: product.desc,
    imagePath: product.imagePath,
    offers:
        product.offers
            ?.map((o) => ProductOffer(discountPrice: o.discountPrice.toInt()))
            .toList() ??
        [],
  );
}

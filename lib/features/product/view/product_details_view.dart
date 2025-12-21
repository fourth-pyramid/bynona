import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/service/service_locator.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../l10n/app_localizations.dart';
import '../../search/view/widgets/search_text_field.dart';
import '../../cart/cubit/cart_cubit.dart';
import '../view_model/product_cubit/product_cubit.dart';
import '../view_model/product_cubit/product_state.dart';
import 'widgets/product_color_section.dart';
import 'widgets/product_expand.dart';
import '../view_model/reviews_cubit/review_cubit.dart';
import '../view_model/reviews_cubit/review_state.dart';
import 'widgets/add_review_section.dart';
import 'widgets/product_bottom_action_bar.dart';
import 'widgets/product_info_section.dart';
import 'widgets/product_reviews_section.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({required this.productId, super.key});

  final int productId;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (context) =>
            getIt<ProductCubit>()..fetchProduct(productId: productId),
      ),
      BlocProvider(create: (context) => getIt<ReviewCubit>()),
    ],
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
  int _selectedQuantity = 1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: SearchTextField(theme: theme)),
      body: InternetStateManager(
        noInternetScreen: const NoInternetScreen(),
        onRestoreInternetConnection: () {
          context.read<ProductCubit>().refreshData();
        },
        child: BlocBuilder<ProductCubit, ProductState>(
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
                    Text(
                      localizations.error_occurred_text,
                      style: theme.textTheme.titleLarge,
                    ),
                    SizedBox(height: 8.toH),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 32.toW),
                      child: Text(
                        state.errorMessage ??
                            localizations.product_load_failed_text,
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 24.toH),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: Text(localizations.back_text),
                    ),
                  ],
                ),
              );
            }

            if (state.status == ProductStatus.success &&
                state.product != null) {
              final product = state.product!.data;

              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProductInfoSection(product: product),

                        /// Description
                        if (product.desc.isNotEmpty) ...[
                          ProductAccordion(
                            title: localizations.product_description_text,
                            child: Text(
                              product.desc,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: Colors.grey[500],
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],

                        /// Color Picker
                        if (product.properties.color.isNotEmpty) ...[
                          ProductAccordion(
                            title: localizations.product_properties_text,
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.0.toH),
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
                          ),
                        ],

                        /// Reviews
                        ProductAccordion(
                          title: localizations.user_reviews_text,
                          child: ProductReviewsSection(
                            reviews: product.reviews,
                          ),
                        ),
                        BlocListener<ReviewCubit, ReviewState>(
                          listener: (context, state) {
                            if (state is ReviewSuccess) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    localizations.review_added_text,
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                              context.read<ProductCubit>().refreshData(
                                showLoading: false,
                              );
                            } else if (state is ReviewFailure) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(state.errorMessage),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            }
                          },
                          child: AddReviewSection(productId: product.id),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }

            return Center(child: Text(localizations.no_data_text));
          },
        ),
      ),
      bottomNavigationBar: BlocListener<CartCubit, CartState>(
        bloc: getIt<CartCubit>(),
        listener: (context, cartState) {
          if (cartState is CartSuccess) {
            String message = '';
            switch (cartState.type) {
              case CartSuccessType.added:
                message = localizations.product_added_to_cart_text;
              case CartSuccessType.removed:
                message = localizations.product_removed_from_cart_text;
              case CartSuccessType.updated:
                message = localizations.product_added_to_cart_text;
            }
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                duration: const Duration(seconds: 2),
              ),
            );
          } else if (cartState is CartError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(cartState.message),
                duration: const Duration(seconds: 2),
              ),
            );
          }
        },
        child: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state.status == ProductStatus.success &&
                state.product != null) {
              return ProductBottomActionBar(
                product: state.product!.data,
                selectedQuantity: _selectedQuantity,
                onQuantityChanged: (quantity) {
                  setState(() {
                    _selectedQuantity = quantity;
                  });
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/service/service_locator.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../l10n/app_localizations.dart';
import '../../search/view/widgets/search_text_field.dart';
import '../../cart/cubit/cart_cubit.dart';
import '../model/product_details_response.dart';
import '../view_model/product_cubit/product_cubit.dart';
import '../view_model/product_cubit/product_state.dart';
import '../view_model/product_details_controller.dart';
import '../view_model/reviews_cubit/review_cubit.dart';
import '../view_model/reviews_cubit/review_state.dart';
import 'widgets/product_attribute_section.dart';
import 'widgets/product_expand.dart';
import 'widgets/product_bottom_action_bar.dart';
import 'widgets/product_info_section.dart';
import 'widgets/product_reviews_section.dart';
import 'widgets/add_review_section.dart';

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
  ProductDetailsController? _controller;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _initController(ProductDetail product) {
    if (_controller == null || _controller!.product.id != product.id) {
      _controller?.dispose();
      _controller = ProductDetailsController(product);
    }
  }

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
        child: BlocConsumer<ProductCubit, ProductState>(
          buildWhen: (previous, current) {
            // Rebuild only if status changes (e.g. initial success, or error)
            // Do NOT rebuild on background success if we already have the controller
            if (previous.status != current.status) return true;
            if (previous.product == null && current.product != null) {
              return true;
            }
            return false;
          },
          listener: (context, state) {
            if (state.status == ProductStatus.success &&
                state.product != null) {
              if (_controller == null) {
                _initController(state.product!.data);
              } else {
                _controller!.updateProduct(state.product!.data);
              }
            }
          },
          builder: (context, state) {
            if (state.status == ProductStatus.loading) {
              return Center(
                child: CustomLoadingIndicator(color: theme.primaryColor),
              );
            }

            if (state.status == ProductStatus.failure) {
              return _ErrorPlaceholder(
                errorMessage: state.errorMessage,
                localizations: localizations,
                theme: theme,
              );
            }

            if (state.status == ProductStatus.success &&
                state.product != null &&
                _controller != null) {
              return ListenableBuilder(
                listenable: _controller!,
                builder: (context, _) {
                  final product = _controller!.product;

                  return CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProductInfoSection(
                              product: product,
                              selectedVariant: _controller!.selectedVariant,
                            ),

                            _ProductDescriptionSection(
                              product: product,
                              localizations: localizations,
                              theme: theme,
                            ),

                            _ProductAttributesSection(
                              controller: _controller!,
                              localizations: localizations,
                              theme: theme,
                            ),

                            _ProductReviewsHeader(
                              product: product,
                              theme: theme,
                            ),

                            _ProductReviewsSection(
                              product: product,
                              theme: theme,
                            ),

                            BlocListener<ReviewCubit, ReviewState>(
                              listener: (context, state) {
                                if (state is ReviewSuccess) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        localizations.add_your_review_text,
                                      ),
                                    ),
                                  );
                                  context.read<ProductCubit>().refreshData(
                                    showLoading: false,
                                  );
                                } else if (state is ReviewFailure) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        localizations.error_occurred_text,
                                      ),
                                      backgroundColor: Colors.red,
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
                },
              );
            }

            return Center(child: Text(localizations.no_data_text));
          },
        ),
      ),
      bottomNavigationBar: BlocListener<CartCubit, CartState>(
        bloc: getIt<CartCubit>(),
        listener: _cartListener,
        child: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state.status == ProductStatus.success &&
                state.product != null &&
                _controller != null) {
              return ListenableBuilder(
                listenable: _controller!,
                builder: (context, _) => ProductBottomActionBar(
                  product: state.product!.data,
                  selectedVariant: _controller!.selectedVariant,
                  selectedQuantity: _controller!.selectedQuantity,
                  onQuantityChanged: _controller!.updateQuantity,
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  void _cartListener(BuildContext context, CartState cartState) {
    final localizations = AppLocalizations.of(context)!;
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
      _showSnackBar(context, message);
    } else if (cartState is CartError) {
      _showSnackBar(context, cartState.message);
    }
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }
}

class _ProductDescriptionSection extends StatelessWidget {
  const _ProductDescriptionSection({
    required this.product,
    required this.localizations,
    required this.theme,
  });

  final ProductDetail product;
  final AppLocalizations localizations;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    if (product.desc.isEmpty) {
      return const SizedBox.shrink();
    }

    return ProductAccordion(
      title: localizations.product_description_text,
      child: Text(
        product.desc,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: Colors.grey[500],
          height: 1.5,
        ),
      ),
    );
  }
}

class _ProductAttributesSection extends StatelessWidget {
  const _ProductAttributesSection({
    required this.controller,
    required this.localizations,
    required this.theme,
  });

  final ProductDetailsController controller;
  final AppLocalizations localizations;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final product = controller.product;
    if (product.properties?.values.isEmpty ?? true) {
      return const SizedBox.shrink();
    }

    return ProductAccordion(
      title: localizations.product_properties_text,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: product.properties!.values.entries.map((entry) {
            final attributeKey = entry.key;
            final values = entry.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 6.toH),
                  child: Text(
                    _getAttributeTitle(attributeKey, localizations),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ProductAttributeSection(
                  values: values,
                  availableValues: controller.getAvailableValues(attributeKey),
                  selectedValue: controller.selectedAttributes[attributeKey],
                  onValueSelected: (value) =>
                      controller.updateAttribute(attributeKey, value),
                ),
                SizedBox(height: 8.toH),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  String _getAttributeTitle(String key, AppLocalizations localizations) {
    final k = key.toLowerCase().trim();
    switch (k) {
      case 'color':
        return localizations.product_colors_text;
      case 'storage':
        return localizations.localeName == 'ar' ? 'المساحة' : 'Storage';
      case 'size':
        return localizations.localeName == 'ar' ? 'المقاس' : 'Size';
      default:
        return key;
    }
  }
}

class _ErrorPlaceholder extends StatelessWidget {
  const _ErrorPlaceholder({
    required this.errorMessage,
    required this.localizations,
    required this.theme,
  });

  final String? errorMessage;
  final AppLocalizations localizations;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) => Center(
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
            errorMessage ?? localizations.product_load_failed_text,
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

class _ProductReviewsHeader extends StatelessWidget {
  const _ProductReviewsHeader({required this.product, required this.theme});

  final ProductDetail product;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    if (product.reviews == null || product.reviews!.isEmpty) {
      return const SizedBox.shrink();
    }

    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final reviewsTitle = isArabic ? 'المراجعات' : 'Reviews';
    final viewAllText = isArabic ? 'عرض الكل' : 'View All';

    return Padding(
      padding: EdgeInsets.fromLTRB(16.toW, 16.toH, 16.toW, 8.toH),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            reviewsTitle,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          InkWell(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: theme.scaffoldBackgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.toR),
                  ),
                ),
                builder: (context) => AllReviewsSheet(product: product),
              );
            },
            child: Text(
              viewAllText,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductReviewsSection extends StatelessWidget {
  const _ProductReviewsSection({required this.product, required this.theme});

  final ProductDetail product;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    if (product.reviews == null || product.reviews!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.toW),
      child: ProductReviewsSection(product: product),
    );
  }
}

import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/service/auth_service.dart';
import '../../../core/service/service_locator.dart';
import '../../../core/utils/show_login_dialog.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../core/utils/widgets/favorite_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../search/view/widgets/search_text_field.dart';
import '../../cart/cubit/cart_cubit.dart';
import '../model/product_details_response.dart';
import '../service/review_service.dart';
import '../view_model/product_cubit.dart';
import '../view_model/product_state.dart';
import 'widgets/product_color_section.dart';
import 'widgets/product_description_section.dart';
import 'widgets/product_expand.dart';
import 'widgets/product_image_carousel.dart';
import 'widgets/quantity_selector.dart';
import '../../../core/models/product.dart' as core_product;
import '../../../core/models/offer.dart' as core_offer;
import '../../../core/models/cart_response.dart';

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

              /// Combine main image with sub-images
              final List<String> images = [
                if (product.imagePath.isNotEmpty) product.imagePath,
                ...product.imagesPath,
              ];
              final double price = double.tryParse(product.price) ?? 0;

              final activeOffer = product.offers.firstOrNull;

              double? discountedPrice;
              if (activeOffer?.disscountPrice != null) {
                final discountPercentage = activeOffer!.disscountPrice
                    .toDouble();
                discountedPrice = price - (price * discountPercentage / 100);
              }

              return CustomScrollView(
                slivers: [
                  // Product Details
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// name
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.toW,
                            vertical: 10.toH,
                          ),
                          child: Text(
                            product.name,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),

                        /// brand
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.toW,
                            vertical: 8.toH,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              /// العلامة التجارية
                              Row(
                                children: [
                                  Text(
                                    localizations.brand_text,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: theme.primaryColor,
                                        ),
                                  ),
                                  const SizedBox(width: 6),
                                  CachedNetworkImage(
                                    imageUrl: product.brand.imagePath,
                                    memCacheWidth: 50,
                                    width: 50.toW,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),

                              /// تقييم المنتج + عدد الريفيوز
                              Row(
                                children: [
                                  _Stars(
                                    rate: product.averageRating,
                                  ), // نجوم حسب متوسط التقييم
                                  const SizedBox(width: 6),
                                  Text(
                                    '(${product.reviewsCount})',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        /// icons
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.toW,
                            vertical: 8.toH,
                          ),
                          child: Row(
                            children: [
                              /// offer
                              if (discountedPrice != null)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.toW,
                                    vertical: 4.toH,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme.primaryColor,
                                    borderRadius: BorderRadius.circular(4.toR),
                                  ),
                                  child: Text(
                                    '${activeOffer!.disscountPrice.toInt()}% ${localizations.discount_text}',
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              const Spacer(),

                              /// Share Button
                              CircleAvatar(
                                backgroundColor: theme.cardColor,
                                child: IconButton(
                                  icon: Icon(
                                    Icons.share,
                                    color: theme.primaryColor,
                                  ),
                                  onPressed: () {},
                                ),
                              ),

                              SizedBox(width: 8.toW),

                              /// Favorite Button
                              FavoriteButton(
                                productId: product.id,
                                size: 28.toW,
                                product: core_product.Product(
                                  id: product.id,
                                  name: product.name,
                                  desc: product.desc,
                                  price: product.price,
                                  imagePath: product.imagePath,
                                  imagesPath: product.imagesPath,
                                  offers: product.offers
                                      .map(
                                        (o) => core_offer.Offer(
                                          id: o.id,
                                          start: o.start,
                                          end: o.end,
                                          productId: o.productId,
                                          createdAt: o.createdAt,
                                          updatedAt: o.updatedAt,
                                          // title: o.title,
                                          // desc: o.desc,
                                          discountPrice: o.disscountPrice,
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// images
                        ProductImageCarousel(images: images),

                        /// price
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.0.toW,
                            vertical: 10.toH,
                          ),
                          child: Row(
                            children: [
                              if (discountedPrice != null) ...[
                                Text(
                                  '${discountedPrice.toStringAsFixed(0)} ${localizations.egp_text}',
                                  style: theme.textTheme.headlineMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: theme.primaryColor,
                                      ),
                                ),
                                SizedBox(width: 8.toW),
                                Text(
                                  '${price.toStringAsFixed(0)} ${localizations.egp_text}',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    decoration: TextDecoration.lineThrough,
                                    color: Colors.grey,
                                  ),
                                ),
                              ] else ...[
                                Text(
                                  '${price.toStringAsFixed(0)} ${localizations.egp_text}',
                                  style: theme.textTheme.headlineMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: theme.primaryColor,
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ),

                        /// Description
                        if (product.desc.isNotEmpty) ...[
                          ProductAccordion(
                            title: localizations.product_description_text,
                            child: ProductDescriptionSection(
                              description: product.desc,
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

                          /// Reviews
                          ProductAccordion(
                            title: localizations.user_reviews_text,
                            child: ProductReviewsSection(
                              reviews: product.reviews,
                            ),
                          ),
                          AddReviewSection(
                            onSubmit: (rate, comment) async {
                              if (getIt<AuthService>().isLoggedIn) {
                                try {
                                  await getIt<ReviewService>().addReview(
                                    productId: product.id,
                                    rate: rate,
                                    comment: comment,
                                  );
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        localizations.review_added_text,
                                      ),
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        localizations.error_occurred_text,
                                      ),
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                }
                              } else {
                                showLoginDialog(context);
                              }
                            },
                          ),
                        ],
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
                message = localizations
                    .product_added_to_cart_text; // Or unique update key if exists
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
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 16.0.toW,
              right: 16.0.toW,
              bottom: 10.toH,
            ),
            child: BlocBuilder<ProductCubit, ProductState>(
              builder: (context, state) {
                if (state.status == ProductStatus.success &&
                    state.product != null) {
                  final product = state.product!.data;
                  final int minQty = product.minQuantity;
                  // Ensure we respect minQuantity even if state is lower (e.g. init at 1)
                  final int effectiveQuantity = _selectedQuantity < minQty
                      ? minQty
                      : _selectedQuantity;

                  return Row(
                    children: [
                      Flexible(
                        flex: 3,
                        child: BlocBuilder<CartCubit, CartState>(
                          bloc: getIt<CartCubit>(),
                          builder: (context, cartState) {
                            final bool isLoading = cartState is CartLoading;
                            Cart? cart;
                            if (cartState is CartLoaded) {
                              cart = cartState.cart;
                            } else if (cartState is CartSuccess) {
                              cart = cartState.cart;
                            }

                            final bool isInCart =
                                cart?.items.any(
                                  (item) => item.id == product.id,
                                ) ??
                                false;

                            return CustomButton(
                              isLoading: isLoading,
                              text: Text(
                                isInCart
                                    ? localizations.product_added_text
                                    : localizations.add_to_cart_text,
                              ),
                              backgroundColor: isInCart
                                  ? Colors.grey
                                  : Theme.of(context).primaryColor,
                              onPressed: isInCart
                                  ? null
                                  : () {
                                      if (getIt<AuthService>().isLoggedIn) {
                                        getIt<CartCubit>().addToCart(
                                          productId: product.id,
                                          quantity: effectiveQuantity,
                                        );
                                      } else {
                                        showLoginDialog(context);
                                      }
                                    },
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 6.toW),
                      Flexible(
                        child: QuantitySelector(
                          selectedQuantity: effectiveQuantity,
                          minQuantity: minQty,
                          maxQuantity: product.stock,
                          onQuantityChanged: (quantity) {
                            setState(() {
                              _selectedQuantity = quantity;
                            });
                          },
                        ),
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }
}

class ProductReviewsSection extends StatelessWidget {
  const ProductReviewsSection({required this.reviews, super.key});

  final List<ProductReview> reviews;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    String formatDate(String date) {
      final DateTime parsedDate = DateTime.parse(date);
      return '${parsedDate.day.toString().padLeft(2, '0')}/'
          '${parsedDate.month.toString().padLeft(2, '0')}/'
          '${parsedDate.year}';
    }

    if (reviews.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(16.toW),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8.toH),
            Text(
              localizations.no_reviews_yet_text,
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: reviews.length,
          itemBuilder: (context, index) {
            final review = reviews[index];
            return Container(
              margin: EdgeInsets.only(bottom: 12.toH),
              padding: EdgeInsets.all(12.toW),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(8.toR),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// user name + rate
                  Row(
                    children: [
                      Text(
                        '${review.user.firstName} ${review.user.lastName}',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      _Stars(rate: review.rate),
                    ],
                  ),

                  SizedBox(height: 8.toH),

                  /// comment
                  if (review.comment.isNotEmpty)
                    Text(review.comment, style: theme.textTheme.bodyMedium),

                  /// date
                  Text(
                    formatDate(review.createdAt),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

class _Stars extends StatelessWidget {
  const _Stars({required this.rate});

  final double rate;

  @override
  Widget build(BuildContext context) => Row(
    children: List.generate(
      5,
      (index) => Icon(
        index < rate ? Icons.star : Icons.star_border,
        color: Colors.amber,
        size: 18,
      ),
    ),
  );
}

class AddReviewSection extends StatefulWidget {
  const AddReviewSection({required this.onSubmit, super.key});

  final void Function(double rate, String comment) onSubmit;

  @override
  State<AddReviewSection> createState() => _AddReviewSectionState();
}

class _AddReviewSectionState extends State<AddReviewSection> {
  final TextEditingController _commentController = TextEditingController();
  double _rate = 0;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.all(16.toW),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.add_your_review_text,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.toH),

          /// stars input
          _StarsInput(
            initialRate: _rate,
            onRateChanged: (rate) {
              setState(() {
                _rate = rate;
              });
            },
          ),
          SizedBox(height: 8.toH),

          /// comment field
          TextField(
            controller: _commentController,
            maxLines: 3,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.toR),
              ),
              hintText: localizations.write_comment_hint_text,
            ),
          ),
          SizedBox(height: 12.toH),

          /// submit button
          CustomButton(
            onPressed: _isLoading
                ? null
                : () async {
                    if (_rate == 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            localizations.please_select_rating_text,
                          ),
                        ),
                      );
                      return;
                    }
                    setState(() {
                      _isLoading = true;
                    });
                    try {
                      widget.onSubmit(_rate, _commentController.text.trim());
                      _commentController.clear();
                      setState(() {
                        _rate = 0;
                        _isLoading = false;
                      });
                    } catch (e) {
                      setState(() {
                        _isLoading = false;
                      });
                      rethrow;
                    }
                  },
            text: _isLoading
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(localizations.sending_text),
                    ],
                  )
                : Text(localizations.submit_review_text),
          ),
        ],
      ),
    );
  }
}

/// Stars input widget
class _StarsInput extends StatelessWidget {
  const _StarsInput({required this.initialRate, required this.onRateChanged});

  final double initialRate;
  final void Function(double) onRateChanged;

  @override
  Widget build(BuildContext context) => Row(
    children: List.generate(5, (index) {
      final filled = index < initialRate;
      return IconButton(
        onPressed: () => onRateChanged(index + 1.0),
        icon: Icon(
          filled ? Icons.star : Icons.star_border,
          color: Colors.amber,
        ),
      );
    }),
  );
}

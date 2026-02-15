import 'package:flutter/material.dart';

import '../../features/product/model/product.dart';
import '../../features/product/view/product_details_view.dart';
import '../../l10n/app_localizations.dart';
import '../utils/navigation_helper.dart';
import 'app_grid_card.dart';
import 'favorite_button.dart';

class ProductGridCard extends StatelessWidget {
  const ProductGridCard({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final activeOffer = product.offers?.firstOrNull;
    final price = double.tryParse(product.displayPrice) ?? 0;
    double? discountedPrice;
    int? discountPercentage;

    if (activeOffer != null) {
      discountPercentage = activeOffer.discountPrice.toInt();
      discountedPrice = price - (price * discountPercentage / 100);
    }

    return AppGridCard(
      title: product.name,
      image: product.displayImage,
      price: discountedPrice != null
          ? discountedPrice.toStringAsFixed(0)
          : product.displayPrice,
      oldPrice: discountedPrice != null ? product.displayPrice : null,
      discount: discountPercentage,
      discountLabel: localizations.discount_text,
      priceLabel: localizations.egp_text,
      favoriteButton: FavoriteButton(productId: product.id, product: product),
      onTap: () => navigateWithTransition(
        context,
        ProductDetailsView(productId: product.id),
      ),
    );
  }
}

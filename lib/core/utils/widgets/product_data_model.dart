/// Data class to standardize product information across different product types
class ProductData {
  const ProductData({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imagePath,
    required this.offers,
  });

  final int id;
  final String name;
  final String price;
  final String description;
  final String imagePath;
  final List<ProductOffer> offers;
}

/// Generic offer interface that different offer types should implement
class ProductOffer {
  const ProductOffer({required this.discountPrice});
  final int discountPrice;
}

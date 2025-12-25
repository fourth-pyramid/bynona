import 'package:flutter/material.dart';
import '../model/product_details_response.dart';

class ProductDetailsController extends ChangeNotifier {
  ProductDetailsController(this.product) {
    _initializeState();
  }

  ProductDetail product;

  final Map<String, String> _selectedAttributes = {};
  int _selectedQuantity = 1;
  ProductVariant? _selectedVariant;

  Map<String, String> get selectedAttributes => _selectedAttributes;
  int get selectedQuantity => _selectedQuantity;
  ProductVariant? get selectedVariant => _selectedVariant;

  void _initializeState() {
    if (product.properties?.values.isNotEmpty == true) {
      product.properties!.values.forEach((key, values) {
        if (values.isNotEmpty) {
          _selectedAttributes[key] = values.first;
        }
      });
    }
    _updateSelectedVariant();
  }

  void updateAttribute(String key, String value) {
    _selectedAttributes[key] = value;

    if (product.variants != null && product.variants!.isNotEmpty) {
      // 1. Try to find a variant that matches ALL current selections (including the new one)
      var matchingVariant = product.variants!
          .where(
            (v) => _selectedAttributes.entries.every(
              (entry) => v.attributes?[entry.key] == entry.value,
            ),
          )
          .firstOrNull;

      // 2. If no exact match (incompatible combination), find a variant that matches the new selection
      // and as many of the others as possible, prioritising the one just clicked.
      matchingVariant ??= product.variants!
          .where((v) => v.attributes?[key] == value)
          .firstOrNull;

      // If we found a variant (exact or closest), update state
      if (matchingVariant != null) {
        _selectedVariant = matchingVariant;
        // Update selection map to match the variant's REAL attributes
        if (matchingVariant.attributes != null) {
          _selectedAttributes
            ..clear()
            ..addAll(matchingVariant.attributes!);
        }
      }

      _capQuantity();
    }
    notifyListeners();
  }

  void updateQuantity(int quantity) {
    if (quantity != _selectedQuantity) {
      _selectedQuantity = quantity;
      _capQuantity();
      notifyListeners();
    }
  }

  void _updateSelectedVariant() {
    if (product.variants != null && product.variants!.isNotEmpty) {
      final matchingVariant =
          product.variants!
              .where(
                (v) => _selectedAttributes.entries.every(
                  (entry) => v.attributes?[entry.key] == entry.value,
                ),
              )
              .firstOrNull ??
          product.variants!.first;

      _selectedVariant = matchingVariant;
      if (matchingVariant.attributes != null) {
        _selectedAttributes
          ..clear()
          ..addAll(matchingVariant.attributes!);
      }

      _capQuantity();
    }
  }

  void _capQuantity() {
    final int maxQty = _selectedVariant?.stock ?? product.displayStock;
    if (_selectedQuantity > maxQty) {
      _selectedQuantity = maxQty;
    }
    if (_selectedQuantity < product.minQuantity) {
      _selectedQuantity = product.minQuantity;
    }
  }

  List<String> getAvailableValues(String attrKey) {
    if (product.variants == null || product.variants!.isEmpty) return [];

    // User requested that color selection remains "fixed" or not crossed out
    if (attrKey.toLowerCase().trim() == 'color') {
      return product.properties?.values[attrKey] ?? [];
    }

    // Filter variants that match ALL OTHER selected attributes
    final otherSelected = Map<String, String>.from(_selectedAttributes)
      ..remove(attrKey);

    return product.variants!
        .where(
          (v) => otherSelected.entries.every(
            (entry) => v.attributes?[entry.key] == entry.value,
          ),
        )
        .map((v) => v.attributes?[attrKey])
        .whereType<String>()
        .toSet()
        .toList();
  }

  void updateProduct(ProductDetail newProduct) {
    product = newProduct;
    notifyListeners();
  }
}

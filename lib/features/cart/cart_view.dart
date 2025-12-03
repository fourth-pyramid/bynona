import 'package:flutter/material.dart';

import 'widget/cart_information.dart';
import 'widget/cart_items_list.dart';

class ProductsCart extends StatelessWidget {
  const ProductsCart({super.key, this.gnToHome});
  final VoidCallback? gnToHome;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('سله التسوق')),
    body: Column(
      children: [
        const Expanded(child: CartItemsList()),
        CartInformation(gnToHome: gnToHome),
      ],
    ),
  );
}

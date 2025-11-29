import 'package:flutter/material.dart';
import '../../core/theme/app_text_style.dart';

import 'widget/prodocet_list_screen.dart';
import 'widget/cheack_paymrnt.dart';

class ProductsCart extends StatelessWidget { // callback للرجوع للـ 
  const ProductsCart({super.key, this.gnToHome});
  final VoidCallback? gnToHome;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          title: Text(
            'سله التسوق',
            style: AppTextStyles().titleSmall.copyWith(color: Colors.black),
          ),
        ),
        body: Column(
          children: [
            // الصفحة اللي تتحرك فوق
            const Expanded(
              child: ProductListScreen(),
            ),

            // الصفحة الثابتة تحت
            CheackPaymrnt(
             gnToHome: gnToHome
            ),
          ],
        ),
      );
}

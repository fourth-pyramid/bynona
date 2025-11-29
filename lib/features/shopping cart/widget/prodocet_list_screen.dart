import 'package:flutter/material.dart';



import '../../../core/utils/widgets/divier.dart';
import 'prodocet_item.dart';


class ProductListScreen extends StatelessWidget {
  
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) =>  ListView(
     //  padding: const EdgeInsets.all(16),
        children: const [
          ProductItemWidget(
            name: "iPhone 15 Pro Max",
            specs:
                "الشاشة: Super Retina XDR\n"
                "مقاس: 6.7 بوصة\n"
                "الكاميرا: ثلاثية بدقة 48 ميجا بكسل\n"
                "المعالج: A17 Pro القوي جدًا\n"
                "التخزين: 256/512 جيجا",
            image: 'assets/images/phone.jpg',
            price: 50000,
          ),
      CustomDivier(),

          ProductItemWidget(
            name: "iPhone 15 Pro Max",
            
            specs:
                "الشاشة: Super Retina XDR\n"
                "مقاس: 6.7 بوصة\n"
                "الكاميرا: ثلاثية بدقة 48 ميجا بكسل\n"
                "المعالج: A17 Pro القوي جدًا\n"
                "التخزين: 256/512 جيجا",
            image: 'assets/images/phone.jpg',
            price: 50000, 
          ),
            CustomDivier(),
               ProductItemWidget(
            name: "iPhone 15 Pro Max",
            
            specs:
                "الشاشة: Super Retina XDR\n"
                "مقاس: 6.7 بوصة\n"
                "الكاميرا: ثلاثية بدقة 48 ميجا بكسل\n"
                "المعالج: A17 Pro القوي جدًا\n"
                "التخزين: 256/512 جيجا",
            image: 'assets/images/phone.jpg',
            price: 50000, 
          ),
        ],
      
    );
}

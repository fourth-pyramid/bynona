import 'package:flutter/material.dart';

import '../../../core/utils/widgets/divider.dart';
import 'cart_item.dart';

class CartItemsList extends StatelessWidget {
  const CartItemsList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> cartItemsData = [
      {
        "name": "iPhone 15 Pro Max",
        "specs":
            "الشاشة: Super Retina XDR\nمقاس: 6.7 بوصة\nالكاميرا: ثلاثية بدقة 48 ميجا بكسل\nالمعالج: A17 Pro القوي جدًا\nالتخزين: 256/512 جيجا",
        "image": 'assets/images/phone.jpg',
        "price": 50000,
      },
      {
        "name": "iPhone 15 Pro Max",
        "specs":
            "الشاشة: Super Retina XDR\nمقاس: 6.7 بوصة\nالكاميرا: ثلاثية بدقة 48 ميجا بكسل\nالمعالج: A17 Pro القوي جدًا\nالتخزين: 256/512 جيجا",
        "image": 'assets/images/phone.jpg',
        "price": 50000,
      },
      {
        "name": "iPhone 15 Pro Max",
        "specs":
            "الشاشة: Super Retina XDR\nمقاس: 6.7 بوصة\nالكاميرا: ثلاثية بدقة 48 ميجا بكسل\nالمعالج: A17 Pro القوي جدًا\nالتخزين: 256/512 جيجا",
        "image": 'assets/images/phone.jpg',
        "price": 50000,
      },
      {
        "name": "iPhone 15 Pro Max",
        "specs":
            "الشاشة: Super Retina XDR\nمقاس: 6.7 بوصة\nالكاميرا: ثلاثية بدقة 48 ميجا بكسل\nالمعالج: A17 Pro القوي جدًا\nالتخزين: 256/512 جيجا",
        "image": 'assets/images/phone.jpg',
        "price": 50000,
      },
      {
        "name": "iPhone 15 Pro Max",
        "specs":
            "الشاشة: Super Retina XDR\nمقاس: 6.7 بوصة\nالكاميرا: ثلاثية بدقة 48 ميجا بكسل\nالمعالج: A17 Pro القوي جدًا\nالتخزين: 256/512 جيجا",
        "image": 'assets/images/phone.jpg',
        "price": 50000,
      },
      {
        "name": "iPhone 15 Pro Max",
        "specs":
            "الشاشة: Super Retina XDR\nمقاس: 6.7 بوصة\nالكاميرا: ثلاثية بدقة 48 ميجا بكسل\nالمعالج: A17 Pro القوي جدًا\nالتخزين: 256/512 جيجا",
        "image": 'assets/images/phone.jpg',
        "price": 50000,
      },
      {
        "name": "iPhone 15 Pro Max",
        "specs":
            "الشاشة: Super Retina XDR\nمقاس: 6.7 بوصة\nالكاميرا: ثلاثية بدقة 48 ميجا بكسل\nالمعالج: A17 Pro القوي جدًا\nالتخزين: 256/512 جيجا",
        "image": 'assets/images/phone.jpg',
        "price": 50000,
      },
      {
        "name": "iPhone 15 Pro Max",
        "specs":
            "الشاشة: Super Retina XDR\nمقاس: 6.7 بوصة\nالكاميرا: ثلاثية بدقة 48 ميجا بكسل\nالمعالج: A17 Pro القوي جدًا\nالتخزين: 256/512 جيجا",
        "image": 'assets/images/phone.jpg',
        "price": 50000,
      },
    ];

    return ListView.builder(
      itemCount: cartItemsData.length * 2 - 1,
      itemBuilder: (context, index) {
        if (index.isOdd) {
          return const CustomDivier();
        }
        final itemIndex = index ~/ 2;
        final item = cartItemsData[itemIndex];
        return CartItem(
          name: item["name"],
          specs: item["specs"],
          image: item["image"],
          price: item["price"],
        );
      },
    );
  }
}

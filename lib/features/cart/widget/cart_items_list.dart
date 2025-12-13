import 'package:flutter/material.dart';

import '../../../core/utils/responsive_helper.dart';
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

    return ListView.separated(
      separatorBuilder: (context, index) => SizedBox(height: 6.toH),
      itemCount: cartItemsData.length,
      itemBuilder: (context, index) {
        final item = cartItemsData[index];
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

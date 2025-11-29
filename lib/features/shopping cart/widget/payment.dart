import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';
import 'information_payment_card.dart';

class Payment extends StatelessWidget {
  const Payment({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    
    appBar: AppBar(
        automaticallyImplyLeading: false,
       surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
     

      title: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back_ios_new_outlined,
              size: 18,
              color: Colors.black,
            ),
          ),

          Text(
            'الدفع',
            style: AppTextStyles().titleSmall.copyWith(color: Colors.black),
          ),
        ],
      ),
    ),

    body: SingleChildScrollView(
      // ignore: avoid_redundant_argument_values
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          Image.asset('assets/images/credit.png'),
          const InformationCard(),
        ],
      ),
    ),
  );
}

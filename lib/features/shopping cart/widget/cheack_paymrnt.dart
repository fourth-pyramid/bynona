import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';

import '../../../core/utils/navigation_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_faded_button.dart';
import '../../../core/utils/widgets/custom_modal_sheet.dart';
import '../../../core/utils/widgets/divier.dart';
import 'payment.dart';

class CheackPaymrnt extends StatelessWidget {
  const CheackPaymrnt({super.key, this.gnToHome});
  final VoidCallback? gnToHome;

  @override
  Widget build(BuildContext context) => Container(
    height: 180,
    width: double.infinity,
    decoration: const BoxDecoration(color: Colors.white),

    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              'قيمة الطلب',
              style: AppTextStyles().titleMedium.copyWith(color: Colors.black),
            ),
            const SizedBox(width: 10),
            Text('المنتجات', style: AppTextStyles().titleMedium),
            const Spacer(),
            Text(
              'ج .م 0',
              style: AppTextStyles().titleMedium.copyWith(color: Colors.black),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'مصاريف التوصيل سيتم حسابها عند صفحة الدفع',
          style: AppTextStyles().labelMedium,
        ),

        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomFadeButton(
              text: 'متابعة التسوق',
              onPressed: gnToHome ?? () {},
              width: 170,
            ),
            const SizedBox(width: 16),
            CustomButton(
              text: 'الدفع',
              width: 170,
              onPressed: () {
                showCustomModalBottomSheet(
                  context: context,
                  builder: (context) => Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الدفع ب',
                          style: AppTextStyles().titleLarge.copyWith(
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 16),

                        ListTile(
                          leading: Image.asset('assets/images/visa.png' , height: 35, width: 35,),
                          title: const Text('******6587'),

                          onTap: () {},
                        ),
                        const CustomDivier(),

                        ListTile(
                          leading: Image.asset(
                            'assets/images/wallet.png',
                            width: 25,
                            height: 25,
                          ),
                          title: const Text('الدفع عند الوصول'),
                          onTap: () {},
                        ),
                       const SizedBox(height: 10,),
                        CustomButton(text: 'ادفع' , onPressed: (){
 navigateWithTransition(
                          context,
                          const Payment(),
                          type: TransitionType.fade,
                        );
                          
                        },)
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    ),
  );
}

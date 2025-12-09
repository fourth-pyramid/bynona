import 'package:flutter/material.dart';

import '../../../core/utils/navigation_helper.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_faded_button.dart';
import '../../../core/utils/widgets/custom_modal_sheet.dart';
import 'payment_view.dart';

class CartInformation extends StatelessWidget {
  const CartInformation({super.key, this.gnToHome});
  final VoidCallback? gnToHome;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.toW,
        vertical: 8.toH,
      ),
      height: 145.toH,
      width: double.infinity,
      // decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('قيمة الطلب', style: theme.textTheme.titleMedium),
              SizedBox(width: 10.toW),
              Text('المنتجات', style: theme.textTheme.titleMedium),
              const Spacer(),
              Text('ج .م 0', style: theme.textTheme.titleMedium),
            ],
          ),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(vertical: 6.toH),
            child: Text(
              'مصاريف التوصيل سيتم حسابها عند صفحة الدفع',
              style: theme.textTheme.bodyMedium,
            ),
          ),

          Padding(
            padding: EdgeInsetsDirectional.only(top: 8.toH),
            child: Row(
              children: [
                Flexible(
                  flex: 3,
                  child: CustomFadeButton(
                    text: 'متابعة التسوق',
                    onPressed: gnToHome ?? () {},
                  ),
                ),
                SizedBox(width: 6.toW),
                Flexible(
                  flex: 2,
                  child: CustomButton(
                    text: const Text('الدفع'),
                    onPressed: () {
                      showCustomModalBottomSheet(
                        context: context,
                        builder: (context) => Padding(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 10.toW,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'الدفع ب',
                                style: theme.textTheme.titleLarge,
                              ),
                              SizedBox(height: 8.toH),

                              ListTile(
                                leading: Image.asset(
                                  'assets/images/visa.png',
                                  height: 35.toH,
                                  width: 35.toW,
                                  color: theme.colorScheme.onSurface,
                                ),
                                title: const Text('6587************'),

                                onTap: () {},
                              ),
                              Divider(color: theme.colorScheme.onSurface),
                              ListTile(
                                leading: Image.asset(
                                  'assets/images/wallet.png',
                                  width: 25.toW,
                                  height: 25.toH,
                                  color: theme.colorScheme.onSurface,
                                ),
                                title: const Text('الدفع عند الوصول'),
                                onTap: () {},
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.symmetric(
                                  vertical: 12.toH,
                                ),
                                child: CustomButton(
                                  text: const Text('ادفع'),
                                  onPressed: () {
                                    navigateWithTransition(
                                      context,
                                      const PaymentView(),
                                      type: TransitionType.fade,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

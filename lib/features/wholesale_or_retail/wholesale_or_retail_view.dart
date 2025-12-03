import 'package:flutter/material.dart';

import '../../core/service/dio_helper.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_button.dart';
import '../../core/utils/widgets/custom_faded_button.dart';
import '../../core/utils/navigation_helper.dart';
import '../layout/layout_view.dart';

class PurchaseTypeView extends StatefulWidget {
  const PurchaseTypeView({super.key});

  @override
  State<PurchaseTypeView> createState() => _PurchaseTypeViewState();
}

class _PurchaseTypeViewState extends State<PurchaseTypeView> {
  String? selectedType;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0.toH),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.jpg', width: 150.toW),
              SizedBox(height: 50.toH),
              Text(
                'اختار نوع التسوق الخاص بك',
                style: theme.textTheme.titleLarge,
              ),
              SizedBox(height: 20.toH),
              Text(
                'هل ترغب بالشراء بالجملة أم\n بالتجزئة؟',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: const Color(0xff2C3E50),
                ),
              ),
              SizedBox(height: 24.toH),

              CustomFadeButton(
                borderRadius: 20,
                textColor: selectedType == 'wholesale'
                    ? Colors.white
                    : AppColors.black87,
                backgroundColor: selectedType == 'wholesale'
                    ? AppColors.primary
                    : Colors.white,
                onPressed: () {
                  setState(() {
                    selectedType = 'wholesale';
                  });
                },
                text: 'جمله',
              ),
              SizedBox(height: 24.toH),

              CustomFadeButton(
                borderRadius: 20,
                textColor: selectedType == 'retail'
                    ? Colors.white
                    : AppColors.black87,
                backgroundColor: selectedType == 'retail'
                    ? AppColors.primary
                    : Colors.white,
                onPressed: () {
                  setState(() {
                    selectedType = 'retail';
                  });
                },
                text: 'قطاعي',
              ),
              SizedBox(height: 50.toH),
              CustomButton(
                onPressed: selectedType != null
                    ? () {
                        debugPrint('اختار المستخدم: $selectedType');
                        DioHelper.setPriceMode(
                          selectedType!.trim().toLowerCase(),
                        );
                        navigateWithTransition(
                          context,
                          const LayoutView(),
                          replace: true,
                        );
                      }
                    : null,
                text: const Text('استمرار'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

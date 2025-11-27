import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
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
  String? selectedType; // لتخزين الاختيار

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: size.height * 0.1),
                Image.asset('assets/images/logo.jpg', width: size.width * 0.5),
                SizedBox(height: size.height * 0.1),
                Text(
                  'اختار نوع التسوق الخاص بك',
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: size.height * 0.02),
                Text(
                  'هل ترغب بالشراء بالجملة أم\n بالتجزئة؟',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: const Color(0xff2C3E50),
                  ),
                ),
                SizedBox(height: size.height * 0.05),

                CustomFadeButton(
                  borderRadius: 20,
                  textColor: selectedType == 'جملة'
                      ? Colors.white
                      : AppColors.black87,
                  backgroundColor: selectedType == 'جملة'
                      ? AppColors.primary
                      : Colors.white,
                  onPressed: () {
                    setState(() {
                      selectedType = 'جملة';
                    });
                  },
                  text: 'جملة',
                ),
                SizedBox(height: size.height * 0.05),

                CustomFadeButton(
                  borderRadius: 20,
                  textColor: selectedType == 'قطاعي'
                      ? Colors.white
                      : AppColors.black87,
                  backgroundColor: selectedType == 'قطاعي'
                      ? AppColors.primary
                      : Colors.white,
                  onPressed: () {
                    setState(() {
                      selectedType = 'قطاعي';
                    });
                  },
                  text: 'قطاعي',
                ),
                SizedBox(height: size.height * 0.14),
                CustomButton(
                  onPressed: selectedType != null
                      ? () {
                          debugPrint('اختار المستخدم: $selectedType');
                          navigateWithTransition(
                            context,
                            const LayoutView(),
                            replace: true,
                            
                          );
                        }
                      : null,
                  text: 'استمرار',
                ),
                SizedBox(height: size.height * 0.07),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

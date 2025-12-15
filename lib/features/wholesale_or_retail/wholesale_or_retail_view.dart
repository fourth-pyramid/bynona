import 'package:flutter/material.dart';

import '../../core/service/dio_helper.dart';
import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_button.dart';
import '../../core/utils/navigation_helper.dart';
import '../layout/layout_view.dart';
import '../../core/service/service_locator.dart';
import '../../core/utils/favorite/cubit/favorite_cubit.dart';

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
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 24.0.toH),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.jpg', width: 150.toW),

              SizedBox(height: 50.toH),

              Text(
                'اختار نوع التسوق الخاص بك',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),

              SizedBox(height: 20.toH),

              Text(
                'هل ترغب بالشراء بالجملة أم\n بالتجزئة؟',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                ),
              ),

              SizedBox(height: 24.toH),

              /// 🔵 زر الجملة
              CustomButton(
                borderRadius: 20,
                textColor: selectedType == 'wholesale'
                    ? theme.primaryColor
                    : theme.colorScheme.onSurface,
                backgroundColor: selectedType == 'wholesale'
                    ? theme.primaryColor
                    : theme.colorScheme.surface,
                onPressed: () {
                  setState(() => selectedType = 'wholesale');
                },
                text: Text(
                  'جمله',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: selectedType == 'wholesale'
                        ? theme.colorScheme.onPrimary
                        : theme.colorScheme.onSurface,
                  ),
                ),
              ),

              SizedBox(height: 24.toH),

              /// 🟢 زر التجزئة
              CustomButton(
                borderRadius: 20,
                textColor: selectedType == 'retail'
                    ? theme.primaryColor
                    : theme.colorScheme.onSurface,
                backgroundColor: selectedType == 'retail'
                    ? theme.primaryColor
                    : theme.colorScheme.surface,
                onPressed: () {
                  setState(() => selectedType = 'retail');
                },
                text: Text(
                  'قطاعي',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: selectedType == 'retail'
                        ? theme.colorScheme.onPrimary
                        : theme.colorScheme.onSurface,
                  ),
                ),
              ),

              SizedBox(height: 50.toH),

              /// زر استمرار
              CustomButton(
                onPressed: selectedType != null
                    ? () {
                        DioHelper.setPriceMode(
                          selectedType!.trim().toLowerCase(),
                        );
                        getIt<FavoriteCubit>().getFavorites();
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

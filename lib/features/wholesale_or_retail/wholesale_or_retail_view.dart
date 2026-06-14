import 'dart:async';

import 'package:bynona/core/di/locator.dart';
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_button.dart';
import 'package:bynona/core/widgets/logo.dart';
import 'package:bynona/features/favorites/viewmodels/favorite_cubit.dart';
import 'package:bynona/features/layout/layout_view.dart';
import 'package:bynona/features/wholesale_or_retail/view_model/price_mode_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PurchaseTypeView extends StatefulWidget {
  const PurchaseTypeView({super.key});

  @override
  State<PurchaseTypeView> createState() => _PurchaseTypeViewState();
}

class _PurchaseTypeViewState extends State<PurchaseTypeView> {
  final ValueNotifier<String?> _selectedTypeNotifier = ValueNotifier<String?>(
    null,
  );

  @override
  void dispose() {
    _selectedTypeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.theme.colorScheme.surface,
    body: SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 24.0.toH),
        child: BlocBuilder<PriceModeCubit, PriceModeState>(
          builder: (context, state) => ValueListenableBuilder<String?>(
            valueListenable: _selectedTypeNotifier,
            builder: (context, selectedTypeRaw, _) => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Logo(width: 180),

                SizedBox(height: 50.toH),

                Text(
                  context.l10n.choose_your_type_of_shopping,
                  style: context.theme.textTheme.titleLarge?.copyWith(
                    color: context.theme.colorScheme.onSurface,
                  ),
                ),

                SizedBox(height: 20.toH),

                Text(
                  context.l10n.do_you_want_to_buy_wholesale_or_retail,
                  textAlign: TextAlign.center,
                  style: context.theme.textTheme.titleMedium?.copyWith(
                    color: context.theme.colorScheme.onSurface.withValues(
                      alpha: 0.8,
                    ),
                  ),
                ),

                SizedBox(height: 24.toH),

                /// 🔵 زر الجملة
                CustomButton(
                  borderRadius: 20,
                  textColor: selectedTypeRaw == 'wholesale'
                      ? context.theme.primaryColor
                      : context.theme.colorScheme.onSurface,
                  backgroundColor: selectedTypeRaw == 'wholesale'
                      ? context.theme.primaryColor
                      : context.theme.colorScheme.surface,
                  onPressed: () {
                    _selectedTypeNotifier.value = 'wholesale';
                  },
                  text: Text(
                    context.l10n.wholesale_text,
                    style: context.theme.textTheme.titleMedium?.copyWith(
                      color: selectedTypeRaw == 'wholesale'
                          ? context.theme.colorScheme.onPrimary
                          : context.theme.colorScheme.onSurface,
                    ),
                  ),
                ),

                SizedBox(height: 24.toH),

                /// 🟢 زر التجزئة
                CustomButton(
                  borderRadius: 20,
                  textColor: selectedTypeRaw == 'retail'
                      ? context.theme.primaryColor
                      : context.theme.colorScheme.onSurface,
                  backgroundColor: selectedTypeRaw == 'retail'
                      ? context.theme.primaryColor
                      : context.theme.colorScheme.surface,
                  onPressed: () {
                    _selectedTypeNotifier.value = 'retail';
                  },
                  text: Text(
                    context.l10n.retail_text,
                    style: context.theme.textTheme.titleMedium?.copyWith(
                      color: selectedTypeRaw == 'retail'
                          ? context.theme.colorScheme.onPrimary
                          : context.theme.colorScheme.onSurface,
                    ),
                  ),
                ),

                SizedBox(height: 50.toH),

                /// زر استمرار
                CustomButton(
                  onPressed: selectedTypeRaw != null
                      ? () {
                          final mode = selectedTypeRaw == 'wholesale'
                              ? PriceMode.wholesale
                              : PriceMode.retail;
                          context.read<PriceModeCubit>().setPriceMode(mode);

                          unawaited(getIt<FavoriteCubit>().getFavorites());
                          unawaited(navigateWithTransition<void>(
                            context,
                            const LayoutView(),
                            replace: true,
                          ));
                        }
                      : null,
                  text: Text(context.l10n.continue_text),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

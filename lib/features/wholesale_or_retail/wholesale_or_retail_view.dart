import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'view_model/price_mode_cubit.dart';
import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_button.dart';
import '../../core/utils/navigation_helper.dart';
import '../../core/utils/widgets/logo.dart';
import '../../l10n/app_localizations.dart';
import '../layout/layout_view.dart';
import '../../core/service/service_locator.dart';
import '../favorites/cubit/favorite_cubit.dart';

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
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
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
                    localizations.choose_your_type_of_shopping,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),

                  SizedBox(height: 20.toH),

                  Text(
                    localizations.do_you_want_to_buy_wholesale_or_retail,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                    ),
                  ),

                  SizedBox(height: 24.toH),

                  /// 🔵 زر الجملة
                  CustomButton(
                    borderRadius: 20,
                    textColor: selectedTypeRaw == 'wholesale'
                        ? theme.primaryColor
                        : theme.colorScheme.onSurface,
                    backgroundColor: selectedTypeRaw == 'wholesale'
                        ? theme.primaryColor
                        : theme.colorScheme.surface,
                    onPressed: () {
                      _selectedTypeNotifier.value = 'wholesale';
                    },
                    text: Text(
                      localizations.wholesale_text,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: selectedTypeRaw == 'wholesale'
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                  ),

                  SizedBox(height: 24.toH),

                  /// 🟢 زر التجزئة
                  CustomButton(
                    borderRadius: 20,
                    textColor: selectedTypeRaw == 'retail'
                        ? theme.primaryColor
                        : theme.colorScheme.onSurface,
                    backgroundColor: selectedTypeRaw == 'retail'
                        ? theme.primaryColor
                        : theme.colorScheme.surface,
                    onPressed: () {
                      _selectedTypeNotifier.value = 'retail';
                    },
                    text: Text(
                      localizations.retail_text,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: selectedTypeRaw == 'retail'
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurface,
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

                            getIt<FavoriteCubit>().getFavorites();
                            navigateWithTransition(
                              context,
                              const LayoutView(),
                              replace: true,
                            );
                          }
                        : null,
                    text: Text(localizations.continue_text),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

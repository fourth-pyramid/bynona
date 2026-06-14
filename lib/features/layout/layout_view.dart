import 'dart:async';

import 'package:bynona/core/di/locator.dart';
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/features/cart/viewmodels/cart_cubit.dart';
import 'package:bynona/features/cart/views/cart_view.dart';
import 'package:bynona/features/categories/viewmodels/category_cubit.dart';
import 'package:bynona/features/categories/views/categories_view.dart';
import 'package:bynona/features/favorites/views/favorites_view.dart';
import 'package:bynona/features/home/viewmodels/home_cubit.dart';
import 'package:bynona/features/home/views/home_view.dart';
import 'package:bynona/features/profile/profile_view.dart';
import 'package:bynona/features/setting_profile/view_model/language_cubit/language_cubit.dart';
import 'package:bynona/features/wholesale_or_retail/view_model/price_mode_cubit.dart';
import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum LayoutTab {
  profile,
  favorites,
  cart,
  categories,
  home;

  static LayoutTab fromIndex(int index) => LayoutTab.values[index];

  IconData get icon {
    switch (this) {
      case LayoutTab.profile:
        return Icons.menu;
      case LayoutTab.favorites:
        return Icons.favorite_border;
      case LayoutTab.cart:
        return Icons.shopping_cart_outlined;
      case LayoutTab.categories:
        return Icons.grid_view;
      case LayoutTab.home:
        return Icons.home_outlined;
    }
  }
}

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  final ValueNotifier<LayoutTab> _currentTabNotifier = ValueNotifier<LayoutTab>(
    LayoutTab.home,
  );
  final ValueNotifier<int> _rebuildNotifier = ValueNotifier<int>(0);
  DateTime? _lastBackPressTime;

  late final List<Widget?> _screens;

  @override
  void initState() {
    super.initState();
    _screens = List.filled(LayoutTab.values.length, null);
    // Pre-load all screens
    for (final tab in LayoutTab.values) {
      _getScreen(tab);
    }
  }

  @override
  void dispose() {
    _currentTabNotifier.dispose();
    _rebuildNotifier.dispose();
    super.dispose();
  }

  Widget _getScreen(LayoutTab tab) {
    final index = tab.index;
    if (_screens[index] != null) return _screens[index]!;

    switch (tab) {
      case LayoutTab.profile:
        _screens[index] = ProfileView(
          key: const PageStorageKey('profile'),
          goToFavourte: () => _currentTabNotifier.value = LayoutTab.favorites,
        );
      case LayoutTab.favorites:
        _screens[index] = const FavoritesView(key: PageStorageKey('favorites'));
      case LayoutTab.cart:
        _screens[index] = BlocProvider.value(
          value: getIt<CartCubit>(),
          child: ProductsCart(
            key: const PageStorageKey('cart'),
            gnToHome: () => _currentTabNotifier.value = LayoutTab.home,
          ),
        );
      case LayoutTab.categories:
        _screens[index] = BlocProvider(
          create: (context) => getIt<CategoryCubit>(),
          child: const CategoriesView(key: PageStorageKey('categories')),
        );
      case LayoutTab.home:
        _screens[index] = BlocProvider(
          create: (context) => getIt<HomeCubit>(),
          child: HomeView(
            key: const PageStorageKey('home'),
            onShowAllSections: () =>
                _currentTabNotifier.value = LayoutTab.categories,
          ),
        );
    }
    return _screens[index]!;
  }

  void showToast(String message) {
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder: (context) => Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 30.toW, vertical: 22.toH),
            decoration: BoxDecoration(
              color: Colors.black.withAlpha((0.6 * 255).toInt()),
              borderRadius: BorderRadius.circular(12.toR),
            ),
            child: Text(
              message,
              style: context.theme.textTheme.bodyLarge?.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    unawaited(
      Future.delayed(const Duration(seconds: 2), () {
        if (overlayEntry.mounted) {
          overlayEntry.remove();
        }
      }),
    );
  }

  void _clearCache() {
    _screens.fillRange(0, _screens.length, null);
    _rebuildNotifier.value++;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;

    return MultiBlocListener(
      listeners: [
        BlocListener<PriceModeCubit, PriceModeState>(
          listener: (context, state) {
            _clearCache();
          },
        ),
        BlocListener<LanguageCubit, LanguageState>(
          listener: (context, state) {
            _clearCache();
          },
        ),
      ],
      child: ValueListenableBuilder<int>(
        valueListenable: _rebuildNotifier,
        builder: (context, _, _) => ValueListenableBuilder<LayoutTab>(
          valueListenable: _currentTabNotifier,
          builder: (context, currentTab, _) => PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (didPop) return;

              if (currentTab != LayoutTab.home) {
                _currentTabNotifier.value = LayoutTab.home;
                return;
              }

              final now = DateTime.now();
              if (_lastBackPressTime == null ||
                  now.difference(_lastBackPressTime!) >
                      const Duration(seconds: 2)) {
                _lastBackPressTime = now;
                _lastBackPressTime = now;
                showToast(context.l10n.press_again_to_exit_text);
                return;
              }
              unawaited(SystemNavigator.pop());
            },
            child: Scaffold(
              body: Stack(
                children: LayoutTab.values.map((tab) {
                  final isCurrent = currentTab == tab;
                  final index = tab.index;
                  if (!isCurrent && _screens[index] == null) {
                    return const SizedBox.shrink();
                  }

                  return Offstage(
                    offstage: !isCurrent,
                    child: TickerMode(
                      enabled: isCurrent,
                      child: KeyedSubtree(
                        key: ValueKey(tab),
                        child: _getScreen(tab),
                      ),
                    ),
                  );
                }).toList(),
              ),
              bottomNavigationBar: SafeArea(
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: CircleNavBar(
                    activeIcons: LayoutTab.values
                        .map(
                          (tab) => Icon(
                            tab.icon,
                            color: context.theme.colorScheme.onPrimary,
                          ),
                        )
                        .toList(),
                    inactiveIcons: LayoutTab.values
                        .map(
                          (tab) => Icon(
                            tab.icon,
                            color: context.theme.iconTheme.color?.withValues(
                              alpha: 0.5,
                            ),
                          ),
                        )
                        .toList(),
                    color: isDark ? const Color(0xff1E1E1E) : Colors.white,
                    circleColor: context.theme.primaryColor,
                    height: 70.toH,
                    activeIndex: currentTab.index,
                    onTap: (index) =>
                        _currentTabNotifier.value = LayoutTab.fromIndex(index),
                    cornerRadius: BorderRadius.only(
                      bottomRight: Radius.circular(24.toR),
                      bottomLeft: Radius.circular(24.toR),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

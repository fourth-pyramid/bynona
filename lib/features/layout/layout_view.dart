import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../wholesale_or_retail/view_model/price_mode_cubit.dart';

import '../../core/service/service_locator.dart';

import '../setting_profile/view_model/language_cubit/language_cubit.dart';
import '../../core/utils/responsive_helper.dart';
import '../../l10n/app_localizations.dart';
import '../cart/cubit/cart_cubit.dart';
import '../categories/view/categories_view.dart';
import '../categories/view_model/category_cubit.dart';
import '../home/all_products/view_model/all_products_cubit.dart';
import '../home/banner/view_model/banner_cubit.dart';
import '../home/home_view.dart';
import '../home/offer_products/view_model/offer_items_cubit.dart';
import '../home/recently_products/view_model/recently_items_cubit.dart';
import '../profile/profile_view.dart';
import '../favorites/favorites_view.dart';
import '../cart/cart_view.dart';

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
    for (var tab in LayoutTab.values) {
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
        _screens[index] = MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt<AllProductsCubit>()),
            BlocProvider(create: (context) => getIt<RecentlyItemsCubit>()),
            BlocProvider(create: (context) => getIt<OfferItemsCubit>()),
            BlocProvider(create: (context) => getIt<BannerCubit>()),
          ],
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
    final theme = Theme.of(context);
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
              style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white),
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 2), () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }

  void _clearCache() {
    _screens.fillRange(0, _screens.length, null);
    _rebuildNotifier.value++;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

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
        builder: (context, _, __) => ValueListenableBuilder<LayoutTab>(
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
                final localizations = AppLocalizations.of(context)!;
                showToast(localizations.press_again_to_exit_text);
                return;
              }
              SystemNavigator.pop();
            },
            child: Scaffold(
              body: Stack(
                children: LayoutTab.values.map((tab) {
                  final bool isCurrent = currentTab == tab;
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
                            color: theme.colorScheme.onPrimary,
                          ),
                        )
                        .toList(),
                    inactiveIcons: LayoutTab.values
                        .map(
                          (tab) => Icon(
                            tab.icon,
                            color: theme.iconTheme.color?.withAlpha(150),
                          ),
                        )
                        .toList(),
                    color: isDark ? const Color(0xff1E1E1E) : Colors.white,
                    circleColor: theme.primaryColor,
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

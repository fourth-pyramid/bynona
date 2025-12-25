import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/service/service_locator.dart';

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

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int _currentIndex = 4;
  DateTime? _lastBackPressTime;

  late final List<Widget?> _screens;
  final List<IconData> _icons = [
    Icons.menu,
    Icons.favorite_border,
    Icons.shopping_cart_outlined,
    Icons.grid_view,
    Icons.home_outlined,
  ];

  @override
  void initState() {
    super.initState();
    _screens = List.filled(_icons.length, null);
  }

  Widget _getScreen(int index) {
    if (_screens[index] != null) return _screens[index]!;

    switch (index) {
      case 0:
        _screens[0] = ProfileView(
          goToFavourte: () => setState(() => _currentIndex = 1),
        );
      case 1:
        _screens[1] = const FavoritesView();
      case 2:
        _screens[2] = BlocProvider.value(
          value: getIt<CartCubit>(),
          child: ProductsCart(
            gnToHome: () => setState(() => _currentIndex = 4),
          ),
        );
      case 3:
        _screens[3] = BlocProvider(
          create: (context) => getIt<CategoryCubit>(),
          child: const CategoriesView(),
        );
      case 4:
        _screens[4] = MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt<AllProductsCubit>()),
            BlocProvider(create: (context) => getIt<RecentlyItemsCubit>()),
            BlocProvider(create: (context) => getIt<OfferItemsCubit>()),
            BlocProvider(create: (context) => getIt<BannerCubit>()),
          ],
          child: HomeView(
            onShowAllSections: () => setState(() => _currentIndex = 3),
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
      overlayEntry.remove();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return PopScope(
      canPop: false,

      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        if (_currentIndex != 4) {
          setState(() {
            _currentIndex = 4;
          });
          return;
        }

        final now = DateTime.now();
        if (_lastBackPressTime == null ||
            now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
          _lastBackPressTime = now;
          final localizations = AppLocalizations.of(context)!;
          showToast(localizations.press_again_to_exit_text);
          return;
        }
        SystemNavigator.pop();
      },
      child: Scaffold(
        body: Stack(
          children: List.generate(_icons.length, (index) {
            final bool isCurrent = _currentIndex == index;
            if (!isCurrent && _screens[index] == null) {
              return const SizedBox.shrink();
            }

            return Offstage(
              offstage: !isCurrent,
              child: TickerMode(
                enabled: isCurrent,
                child: KeyedSubtree(
                  key: ValueKey(index),
                  child: _getScreen(index),
                ),
              ),
            );
          }),
        ),
        bottomNavigationBar: Directionality(
          textDirection: TextDirection.ltr,
          child: CircleNavBar(
            activeIcons: _icons
                .map((e) => Icon(e, color: theme.colorScheme.onPrimary))
                .toList(),
            inactiveIcons: _icons
                .map(
                  (e) => Icon(e, color: theme.iconTheme.color?.withAlpha(150)),
                )
                .toList(),
            color: isDark ? const Color(0xff1E1E1E) : Colors.white,
            circleColor: theme.primaryColor,
            height: 70.toH,
            activeIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
            cornerRadius: BorderRadius.only(
              bottomRight: Radius.circular(24.toR),
              bottomLeft: Radius.circular(24.toR),
            ),
          ),
        ),
      ),
    );
  }
}

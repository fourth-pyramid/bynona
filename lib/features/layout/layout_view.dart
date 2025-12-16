import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/service/service_locator.dart';

import '../../core/utils/responsive_helper.dart';
import '../cart/cubit/cart_cubit.dart';
import '../categories/view/categories_view.dart';
import '../home/all_products/view_model/all_products_cubit.dart';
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
  int _currentIndex = 4; // Home tab
  DateTime? _lastBackPressTime;

  late final List<Widget> _screens;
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

    _screens = [
      ProfileView(goToFavourte: () => setState(() => _currentIndex = 1)),
      const FavoritesView(),
      BlocProvider.value(
        value: getIt<CartCubit>(),
        child: ProductsCart(gnToHome: () => setState(() => _currentIndex = 4)),
      ),
      const CategoriesView(),
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => getIt<AllProductsCubit>()),
          BlocProvider(create: (context) => getIt<RecentlyItemsCubit>()),
          BlocProvider(create: (context) => getIt<OfferItemsCubit>()),
        ],
        child: HomeView(
          onShowAllSections: () => setState(() => _currentIndex = 3),
        ),
      ),
    ];

    // Listen to auth changes to reset cart and favorites on logout
    // context.read<AuthService>().addListener(_onAuthChanged);
  }

  // void _onAuthChanged() {
  //   final authService = context.read<AuthService>();
  //   if (!authService.isLoggedIn) {
  //     // User logged out, reset cart and favorites
  //     getIt<CartCubit>().reset();
  //     getIt<FavoriteCubit>().reset();
  //   }
  // }

  // @override
  // void dispose() {
  //   context.read<AuthService>().removeListener(_onAuthChanged);
  //   super.dispose();
  // }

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
            _currentIndex = 4; // ارجع للـ Home tab
          });
          return;
        }

        final now = DateTime.now();
        if (_lastBackPressTime == null ||
            now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
          _lastBackPressTime = now;
          showToast('اضغط مره اخري للخروج من التطبيق');
          return;
        }
        SystemNavigator.pop(); // يسمح بالخروج
      },
      child: Scaffold(
        body: Stack(
          children: List.generate(
            _screens.length,
            (index) => Offstage(
              offstage: _currentIndex != index,
              child: TickerMode(
                enabled: _currentIndex == index,
                child: KeyedSubtree(
                  key: ValueKey(index),
                  child: _screens[index],
                ),
              ),
            ),
          ),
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

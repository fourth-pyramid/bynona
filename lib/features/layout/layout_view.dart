import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/service/service_locator.dart';
import '../../core/utils/responsive_helper.dart';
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
  int _currentIndex = 4;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();

    _screens = [
      ProfileView(goToFavourte: () => setState(() => _currentIndex = 1)),
      const FavoritesView(),
      ProductsCart(gnToHome: () => setState(() => _currentIndex = 4)),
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
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: List.generate(
          _screens.length,
          (index) => Offstage(
            offstage: _currentIndex != index,
            child: TickerMode(
              enabled: _currentIndex == index,
              child: _screens[index],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Directionality(
        textDirection: TextDirection.ltr,
        child: CircleNavBar(
          activeIcons: [
            Icon(Icons.menu, color: theme.colorScheme.onPrimary),
            Icon(Icons.favorite_border, color: theme.colorScheme.onPrimary),
            Icon(
              Icons.shopping_cart_outlined,
              color: theme.colorScheme.onPrimary,
            ),
            Icon(Icons.grid_view, color: theme.colorScheme.onPrimary),
            Icon(Icons.home_outlined, color: theme.colorScheme.onPrimary),
          ],
          inactiveIcons: [
            Icon(
              Icons.menu,
              color: theme.iconTheme.color?.withAlpha((0.6 * 255).toInt()),
            ),
            Icon(
              Icons.favorite_border,
              color: theme.iconTheme.color?.withAlpha((0.6 * 255).toInt()),
            ),
            Icon(
              Icons.shopping_cart_outlined,
              color: theme.iconTheme.color?.withAlpha((0.6 * 255).toInt()),
            ),
            Icon(
              Icons.grid_view,
              color: theme.iconTheme.color?.withAlpha((0.6 * 255).toInt()),
            ),
            Icon(
              Icons.home_outlined,
              color: theme.iconTheme.color?.withAlpha((0.6 * 255).toInt()),
            ),
          ],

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
    );
  }
}

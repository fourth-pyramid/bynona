import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/responsive_helper.dart';
import '../categories/view/categories_view.dart';
import '../home/all_items/repo/all_products_repo.dart';
import '../home/all_items/service/all_products_service.dart';
import '../home/all_items/view_model/all_products_cubit.dart';
import '../home/home_view.dart';
import '../home/recently_items/repo/recently_items_repo.dart';
import '../home/recently_items/service/recently_items_service.dart';
import '../home/recently_items/view_model/recently_items_cubit.dart';
import '../profile/profile_view.dart';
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
      const Center(child: Text('Wishlist Screen')),
      ProductsCart(gnToHome: () => setState(() => _currentIndex = 4)),
      const CategoriesView(),
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AllProductsCubit(
              repository: AllProductsRepo(service: AllProductsService()),
            ),
          ),
          BlocProvider(
            create: (context) => RecentlyItemsCubit(
              repository: RecentlyItemsRepo(service: RecentlyItemsService()),
            ),
          ),
        ],
        child: HomeView(
          onShowAllSections: () => setState(() => _currentIndex = 3),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) => Scaffold(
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
        activeIcons: const [
          Icon(Icons.menu, color: Colors.white),
          Icon(Icons.favorite_border, color: Colors.white),
          Icon(Icons.shopping_cart_outlined, color: Colors.white),
          Icon(Icons.grid_view, color: Colors.white),
          Icon(Icons.home_outlined, color: Colors.white),
        ],
        inactiveIcons: const [
          Icon(Icons.menu, color: Color(0xff8B8B8B)),
          Icon(Icons.favorite_border, color: Color(0xff8B8B8B)),
          Icon(Icons.shopping_cart_outlined, color: Color(0xff8B8B8B)),
          Icon(Icons.grid_view, color: Color(0xff8B8B8B)),
          Icon(Icons.home_outlined, color: Color(0xff8B8B8B)),
        ],
        color: Colors.white,
        circleColor: Theme.of(context).primaryColor,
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

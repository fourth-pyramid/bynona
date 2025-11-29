import 'package:flutter/material.dart';

import '../categories/categories_view.dart';
import '../home/home_view.dart';
import '../profile/profile_view.dart';
import '../shopping cart/shopping_catr_view.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({required this.selectedType, super.key});
  final String selectedType;

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int _currentIndex = 0;

  List<Widget> get _screens => [
    HomeView(
      onShowAllSections: () {
        setState(() {
          _currentIndex = 1;
        });
      }, 
    
    ),
    const CategoriesView(),
    ProductsCart(
 gnToHome: () {
    setState(() {
      _currentIndex = 0;
    });
  },

   ),
    const Center(child: Text('Wishlist Screen')),
    const Center(child: Text('Profile Screen')),
     ProfileView(
      goToFavourte: () {
        setState(() {
          _currentIndex = 4;
        });
      },
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: _currentIndex, children: _screens),
    bottomNavigationBar: BottomNavigationBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 20,
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      selectedFontSize: 13,
      unselectedFontSize: 11,
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: Colors.grey,
      items: [
        BottomNavigationBarItem(
          icon: _buildIcon('assets/icons/home.png', 0),
          label: 'الرئيسية',
        ),
        BottomNavigationBarItem(
          icon: _buildIcon('assets/icons/category.png', 1),
          label: 'الأقسام',
        ),
        BottomNavigationBarItem(
          icon: _buildIcon('assets/icons/cart.png', 2),
          label: 'عربة التسويق',
        ),
        BottomNavigationBarItem(
          icon: _buildIcon('assets/icons/offers.png', 3),
          label: 'العروض',
        ),
        BottomNavigationBarItem(
          icon: _buildIcon('assets/icons/favourite.png', 4),
          label: 'المفضلة',
        ),
        BottomNavigationBarItem(
          icon: _buildIcon('assets/icons/more.png', 5),
          label: 'المزيد',
        ),
      ],
    ),
  );
  Widget _buildIcon(String path, int index) => ColorFiltered(
    colorFilter: ColorFilter.mode(
      _currentIndex == index
          ? Theme.of(context).primaryColor
          : const Color(0xff8B8B8B),
      BlendMode.srcIn,
    ),
    child: Image.asset(path, width: 24, height: 24),
  );
}

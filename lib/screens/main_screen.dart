import 'package:flutter/material.dart';
import 'package:product_api_task/providers/nav_provider.dart';
import 'package:product_api_task/screens/cart_screen.dart';
import 'package:product_api_task/screens/favorite_screen.dart';
import 'package:product_api_task/screens/home_screen.dart';
import 'package:product_api_task/utils/app_colors.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final navProvider = context.watch<NavProvider>();
    final cartProvider = context.watch<CartProvider>();
    final List<Widget> screens=[
      HomeScreen(),
      FavoriteScreen(),
      CartScreen(),
      Center(child: Text("Profile"),),
    ];
    return Scaffold(
      /*bottomNavigationBar start here*/
      bottomNavigationBar: navProvider.currentIndex==2 && cartProvider.cartItems.isNotEmpty?const SizedBox.shrink(): BottomNavigationBar(
        showUnselectedLabels: false,
        showSelectedLabels: false,
        type: BottomNavigationBarType.fixed,
        currentIndex: navProvider.currentIndex,
        onTap:  navProvider.changeIndex,
        backgroundColor: AppColors.whiteColor,
        selectedItemColor:AppColors.primaryColor,
        unselectedItemColor:AppColors.greyColor,
        items:const [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home",),
          BottomNavigationBarItem(icon: Icon(Icons.favorite),label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined),label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
        ],
      ),
      /*bottomNavigationBar end here*/
      body: screens[navProvider.currentIndex],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:food_delevry_app/screens/main/nav_page/home/home_page.dart';
import 'package:food_delevry_app/theme/style.dart';

import 'nav_page/cart/cart_page.dart';
import 'nav_page/profile/profile_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentPageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: BottomNavigationBar(
            selectedItemColor: AppColors.primaryColor,
            selectedLabelStyle: TextStyle(color: AppColors.primaryColor),

            onTap: (index){
              setState(() {
                _currentPageIndex = index;
              });
            },
            currentIndex: _currentPageIndex,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.shopping_cart),label: "Cart"),
              BottomNavigationBarItem(icon: Icon(Icons.account_circle_rounded),label: "Account"),
            ]),
      body: _switchPagesOnIndex(_currentPageIndex),

    );
  }
  _switchPagesOnIndex(int index){
    switch(index){
      case 0 :{
        return HomePage();
      } case 1 :{
        return CartPage();
      } case 2 :{
        return ProfilePage();
      }
    }
  }
}

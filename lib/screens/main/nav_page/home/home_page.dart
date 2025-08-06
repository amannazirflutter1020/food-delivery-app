import 'package:flutter/material.dart';
import 'package:food_delevry_app/screens/main/nav_page/home/home_categery/food/food_main_page.dart';
import 'package:food_delevry_app/theme/style.dart';

import 'home_categery/grocery_and_fruit/grocery_and_fruit_main_page.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(margin: EdgeInsets.symmetric(horizontal: 15,vertical: 40),
        child: Column(
        children: [
          _homeCategoryItemWidget(
            context,
            tittle: "Grocery",
            description: "Order fresh vegetables & fruits anytime, anywhere",
            image: "assets/home_image_1.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => GroceryAndFruitMainPage()),
              );
            },
          ),
          SizedBox(height: 20,),
          _homeCategoryItemWidget(
            context,
            tittle: "Food",
            description: "Order from your favorite restaurant and home chefs. ",
            image: "assets/home_image_2.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FoodMainPage()),
              );
            },
          ),
        ],
      ),)
    );
  }

  _homeCategoryItemWidget(
    BuildContext context, {
    required String tittle,
    required String description,
    required String image,
    required VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        width: double.infinity,
        height: MediaQuery.of(context).size.height * 0.20,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 1),
              spreadRadius: 1.5,
              blurRadius: 5.5,
              color: Colors.grey.shade300,
            ),
          ],
        ),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tittle,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(image),
            ],
          ),
        ),
      ),
    );
  }
}

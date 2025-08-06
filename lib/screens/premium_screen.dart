import 'package:flutter/material.dart';
import 'package:food_delevry_app/screens/main/main_screen.dart';
import 'package:food_delevry_app/theme/style.dart';
import 'package:food_delevry_app/widgets/button_container_widget.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child:  Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Center(child: Image.asset('assets/word_app_logo.png')),
              SizedBox(height: 20),
              Text(
                "The best of your \n neighbourhood \n ndelivered for less.",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15,),
              _singlePremiumItemWidget(tittle: "save an average of \n4 to 5 per order.",icon:Icon(Icons.food_bank,color: AppColors.primaryColor,)),
              SizedBox(height: 15,),
              _singlePremiumItemWidget(tittle: "look for FoodPrime logo to find\nIk eligible restaurants.",icon:Icon(Icons.restaurant,color: AppColors.primaryColor)),
              SizedBox(height: 15,),
              _singlePremiumItemWidget(tittle: "Enjoy zero delivery fee and reduced \nservice fee on order \$12.",icon:Icon(Icons.shopping_cart,color: AppColors.primaryColor)),
              SizedBox(height: 15,),
              _singlePremiumItemWidget(tittle: "Frr 1 month, \$9.99 monthly \nafter, easily cancel anything.",icon:Icon(Icons.calendar_today,color: AppColors.primaryColor)),
              SizedBox(height: 20,),
              Container(
                height: 3,
                width: double.infinity,
                color: Colors.grey,
              ),
              SizedBox(height: 20,),
              ButtonContainerWidget(title: "Try FoodPrime free 1 month"),
              SizedBox(height: 20,),
              GestureDetector(onTap: (){
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_)=>MainScreen()), (route)=>false);
              },child: Center(child: Text("Skip",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black,fontSize: 16),)),
              ),
              SizedBox(height: 20,),
              RichText(textAlign: TextAlign.center,
                  text: TextSpan(text: "By tapping the button, I agree to the",style: TextStyle(color: Colors.black),
                  children: [
                    TextSpan(text: "Terms",style: TextStyle(color: AppColors.primaryColor)),
                    TextSpan(text: "and an automatic monthly charge of \$9.99 until I",style: TextStyle(color: Colors.black),),
                    TextSpan(text: "Cancel",style: TextStyle(color: AppColors.primaryColor)),
                    TextSpan(text: "Cancel in account prior to any renewal to avoid charges.",style: TextStyle(color: Colors.black))
                  ]
                  ),
              )
            ],
          ),
        ),

    );
  }
  _singlePremiumItemWidget({Widget? icon, String? tittle}){
    return Row(
      children: [
        icon!,
        SizedBox(width: 10,),
        Text("$tittle",style: TextStyle(fontSize: 17),)
      ],
    );
  }
}

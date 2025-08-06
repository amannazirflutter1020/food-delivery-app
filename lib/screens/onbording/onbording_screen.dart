import 'package:flutter/material.dart';
import 'package:food_delevry_app/screens/auth/login_page.dart';
import 'package:food_delevry_app/screens/onbording/onbording_entity.dart';
import 'package:food_delevry_app/theme/style.dart';
import 'package:food_delevry_app/widgets/button_container_widget.dart';

class OnbordingScreen extends StatefulWidget {
  const OnbordingScreen({super.key});

  @override
  State<OnbordingScreen> createState() => _OnbordingScreenState();
}

class _OnbordingScreenState extends State<OnbordingScreen> {
  List<OnBoardingEntity> onBoardingData = OnBoardingEntity.onBoardingData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(itemCount: onBoardingData.length,
          itemBuilder: (context,index){
        return Container(
          margin: EdgeInsets.symmetric(vertical: 80),
          child: Column(
            children: [
              Image.asset("assets/word_app_logo.png"),
              SizedBox(height: 100,),
              Image.asset("assets/${onBoardingData[index].image}"),
              SizedBox(height: 40,),
              Text("${onBoardingData[index].title}",
              style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold,),),
              SizedBox(height: 20,),
              Text("${onBoardingData[index].description}",
              textAlign: TextAlign.center,style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.grey),
              ),
              SizedBox(height: 30,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 10,width: 10,
                    decoration: BoxDecoration(
                      color: index == 0? AppColors.primaryColor :Colors.grey,
                      shape: BoxShape.circle
                    ),
                  ),SizedBox(width: 10,),
                  Container(
                    height: 10,width: 10,
                    decoration: BoxDecoration(
                      color: index == 1? AppColors.primaryColor :Colors.grey,
                      shape: BoxShape.circle
                    ),
                  ),
                  SizedBox(width: 10, ),
                  Container(
                    height: 10,width: 10,
                    decoration: BoxDecoration(
                      color: index == 2? AppColors.primaryColor :Colors.grey,
                      shape: BoxShape.circle
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30,),
                   index == 2
                  ?Padding(padding:const EdgeInsets.symmetric(horizontal: 15.0),
                  child: ButtonContainerWidget(title: 'Get Start',
                  hasIcon: true,
                    icon: Icons.arrow_forward_ios,
                    onTap: (){
                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>LoginPage ()),
                          (route) => false,);

                    },
                  ),
                      )
                  :Container(),
            ],

          ),
        );
      }),
    );
  }
}

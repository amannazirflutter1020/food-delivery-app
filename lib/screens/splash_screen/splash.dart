import 'package:flutter/material.dart';
import 'package:food_delevry_app/screens/main/main_screen.dart';
import 'package:food_delevry_app/theme/style.dart';

class Splash extends StatefulWidget {
  final Widget child;
  const Splash({super.key,required this.child});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState(){
    Future.delayed(Duration(milliseconds: 1000)).then((value){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>widget.child),);
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(
        child: Image.asset('assets/app_logo.png'),
      )

    );
  }
}

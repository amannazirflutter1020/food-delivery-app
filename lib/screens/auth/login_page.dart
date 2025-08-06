import 'package:flutter/material.dart';
import 'package:food_delevry_app/screens/auth/sign_up.dart';
import 'package:food_delevry_app/screens/premium_screen.dart';
import 'package:food_delevry_app/theme/style.dart';
import 'package:food_delevry_app/widgets/button_container_widget.dart';
import 'package:food_delevry_app/widgets/form_container_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _rememberMeCheckValue = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 140),
                    Text(
                      'Log In',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    FormContainerWidget(hintText: 'Email or user name'),
                    SizedBox(height: 20),
                    FormContainerWidget(hintText: 'Password'),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              activeColor: AppColors.primaryColor,
                              value: _rememberMeCheckValue,
                              onChanged: (value) {
                                setState(() {
                                  _rememberMeCheckValue = value!;
                                });
                              },
                            ),
                            Text('Remember Me', style: TextStyle(fontSize: 15)),
                          ],
                        ),
                        Text(
                          'Forget Password',
                          style: TextStyle(color: AppColors.primaryColor),
                        ),
                      ],
                    ),
                    ButtonContainerWidget(
                      title: 'Log in',
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => SignUp()),
                          (route) => false,
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            height: 1,
                            color: Colors.black,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text('or'),
                        ),
                        Expanded(
                          child: Container(
                            height: 1,
                            width: double.infinity,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _opetionSignIn(
                          image: Image.asset('assets/google_logo.png'),
                          color: Colors.red,
                        ),
                        SizedBox(width: 20),
                        _opetionSignIn(
                          image: Image.asset('assets/facebook_logo.png'),
                          color: Colors.blue.shade900,
                        ),
                        SizedBox(width: 20),
                        _opetionSignIn(
                          image: Image.asset('assets/linkedin_logo.png'),
                          color: Colors.blue.shade600,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account?",style: TextStyle(fontSize: 15),),
                GestureDetector(onTap: (){
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_)=>SignUp()), (route)=>false);
                },child: Text("Create account",style: TextStyle(fontSize: 15,color: AppColors.primaryColor),),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _opetionSignIn({required Image image, required Color color}) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color,
      ),
      child: Center(child: image),
    );
  }
}

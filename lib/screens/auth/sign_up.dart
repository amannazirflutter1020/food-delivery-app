import 'package:flutter/material.dart';
import 'package:food_delevry_app/screens/auth/login_page.dart';
import 'package:food_delevry_app/screens/premium_screen.dart';
import 'package:food_delevry_app/theme/style.dart';
import 'package:food_delevry_app/widgets/button_container_widget.dart';
import 'package:food_delevry_app/widgets/form_container_widget.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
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
                      "Sign Up",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    FormContainerWidget(hintText: "Username"),
                    SizedBox(height: 20),
                    FormContainerWidget(hintText: "Email"),
                    SizedBox(height: 20),
                    FormContainerWidget(hintText: "Password"),
                    SizedBox(height: 20),
                    FormContainerWidget(hintText: "Phone number"),
                    SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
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
                
                        Expanded(
                          child: RichText(
                            maxLines: 2,
                            text: const TextSpan(
                              text: "By signing up you accept the ",
                              style: TextStyle(color: Colors.black),
                              children: [
                                TextSpan(
                                  text: "Team of service ",
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                                TextSpan(
                                  text: "and ",
                                  style: TextStyle(color: Colors.black),
                                ),
                                TextSpan(
                                  text: "Privacy Policy",
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    ButtonContainerWidget(
                      title: "Sign up",
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => PremiumScreen()),
                          (route) => false,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "already have an account?",
                  style: TextStyle(fontSize: 15),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => LoginPage()),
                      (route) => false,
                    );

                  },
                  child: Text(
                    "Log In",
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

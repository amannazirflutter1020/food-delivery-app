import 'package:flutter/material.dart';
import 'package:food_delevry_app/theme/style.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        centerTitle: true,
        title: Image.asset("assets/word_app_logo.png"),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.settings,color: Colors.black,)),
          SizedBox(width: 10,)
        ],
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset("assets/user_profile.png"),
                SizedBox(width: 10,),
                Text("John smith",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)
              ],
            ),
            SizedBox(height: 10,),
            Container(
              width: double.infinity,
              height: 1,
              color: Colors.grey.shade400,
            ),
            SizedBox(height: 20,),
            _settingItem(
              tittle: "Language",
              prefixIcon: Icons.language,
            ),
            SizedBox(height: 15,),
      _settingItem(
        tittle: "Help",
        prefixIcon: Icons.help,
      ),
            SizedBox(height: 15,),
      _settingItem(
        tittle: "Theme",
        prefixIcon: Icons.light_mode_outlined,
      ),
            SizedBox(height: 15,),
          ],
        ),
      ),
    );
  }
  _settingItem({String? tittle, IconData? prefixIcon}){
    return Container(
      width: double.infinity,
      height: 50,
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      decoration: BoxDecoration(color: AppColors.lightGreyColor,
          borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(prefixIcon,size: 30,),
              SizedBox(width: 10,),
              Text("$tittle",style: TextStyle(fontSize: 16),)
            ],
          ),
          Icon(Icons.arrow_forward_ios),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:food_delevry_app/data/food_prime_data.dart';
import 'package:food_delevry_app/screens/main/nav_page/home/home_categery/food/food_detail_page.dart';
import 'package:food_delevry_app/theme/style.dart';

import '../../../../../../widgets/search_widget.dart';
import '../../../../../search/search_page.dart';

class FoodMainPage extends StatefulWidget {
  const FoodMainPage({super.key});

  @override
  State<FoodMainPage> createState() => _FoodMainPageState();
}

class _FoodMainPageState extends State<FoodMainPage> {
  int _currentSelectedCategory = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.whiteColor,
        leading: GestureDetector(onTap: ()=>{Navigator.pop(context),},
        child: Icon(Icons.arrow_back_ios,color: Colors.black,),
        ),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 20,vertical: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
              children: [
          Row(
          children: [
          Expanded(child: SearchWidget(
              onTap : (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> SearchPage()));
                }
                ),
              ),
              SizedBox(width: 10,),
              Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
              ),
              child: Center(child: Icon(Icons.settings_voice,color: AppColors.whiteColor,)),
              ),
          
              ],
              ),
              SizedBox(height: 30,),
              Row(mainAxisAlignment: MainAxisAlignment.start,
              children: [
              Text("Categories",style:TextStyle(fontSize: 16) ,),
              ],
              ),
              SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _singleCategoryItemEidget(
                        tittle: "Burger",
                        color: _currentSelectedCategory == 0
                            ? AppColors.primaryColor : Colors.grey.shade400,
                        onTap: (){
                          setState((){
                            _currentSelectedCategory = 0;
                          }
                          );
                        }
                    ),
                    _singleCategoryItemEidget(
                        tittle: "Pizza",
                        color: _currentSelectedCategory == 1
                            ? AppColors.primaryColor : Colors.grey.shade400,
                        onTap: (){
                          setState((){
                            _currentSelectedCategory = 1;
                          }
                          );
                        }
                    ),
                    _singleCategoryItemEidget(
                        tittle: "Sandwich",
                        color: _currentSelectedCategory == 2
                            ? AppColors.primaryColor : Colors.grey.shade400,
                        onTap:(){
                          setState((){
                            _currentSelectedCategory = 2;
                          }
                          );
                        }
                    ),
          
                  ],
                ),
                SizedBox(height: 15,),
                Text("Today Special Offer",style: TextStyle(fontSize: 20),),
                SizedBox(height: 20,),
                _switchSpecialCategoryOnSelectedIndex(_currentSelectedCategory),
                SizedBox(height: 20,),
                Text("Poplar Now",style: TextStyle(fontSize: 20),),
                 _switchPopularCategoryOnSelectedIndex(_currentSelectedCategory)
              ],
          ),
        ),
      ),
    );
  }
  _singleCategoryItemEidget({VoidCallback? onTap, Color? color, String? tittle,}){
    return Expanded(child: GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5),
        width: 110,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),color: color,
        ),
        child: Center(
          child: Text("$tittle",style: TextStyle(color: AppColors.whiteColor),),
        ),
      ),
    ));
  }
  _switchSpecialCategoryOnSelectedIndex(int index) {
    switch (index) {
      case 0 :
        {
          return _buildSpecialBurgerList();
        }
      case 1 :
        {
          return _builderSpecialPizzaList();
        }
      case 2 :
        {
          return _builderSpecialSandwich();
        }
    }
  }
      _buildSpecialBurgerList(){
      return SizedBox(
        height: 255,
        child:  ListView(
          scrollDirection: Axis.horizontal,
          children: 
            BURGER_SPECIAL_CATEGORY_LIST.map((specialBurger){
              return GestureDetector(onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>FoodDetailPage(data: specialBurger)));
              },
                child: SizedBox(
                  width: 300,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Image.asset("assets/${specialBurger["image"]}",fit: BoxFit.cover,),
                      ),
                      SizedBox(height: 5,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("${specialBurger["title"]}",style: TextStyle(fontWeight: FontWeight.bold),),
                              Text("\$5 Delivery Fee 20 - 40 min",style: TextStyle(color: Colors.grey.shade700),),
                            ],
                          ),
                          Container(
                            margin: EdgeInsets.only(right: 20),
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(color: Colors.grey.shade300,shape: BoxShape.circle),
                          child: Center(
                            child: Text("${specialBurger["rating"]}"),
                          ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            }).toList(),
     ),
      );

    }
  _builderSpecialPizzaList(){
    return SizedBox(
      height: 255,
      child:  ListView(
        scrollDirection: Axis.horizontal,
        children:
        PIZZA_SPECIAL_CATEGORY_LIST.map((pizza){
          return GestureDetector(onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>FoodDetailPage(data: pizza)));
          },
            child: SizedBox(
              width: 300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Image.asset("assets/${pizza["image"]}",fit: BoxFit.cover,),
                  ),
                  SizedBox(height: 5,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${pizza["title"]}",style: TextStyle(fontWeight: FontWeight.bold),),
                          Text("\$5 Delivery Fee 20 - 40 min",style: TextStyle(color: Colors.grey.shade700),),
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 20),
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(color: Colors.grey.shade300,shape: BoxShape.circle),
                        child: Center(
                          child: Text("${pizza["rating"]}"),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
  _builderSpecialSandwich(){
    return SizedBox(
      height: 255,
      child:  ListView(
        scrollDirection: Axis.horizontal,
        children:
        SANDWICH_SPECIAL_CATEGORY_LIST.map((sandwich){
          return GestureDetector(onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>FoodDetailPage(data: sandwich)));
          },
            child: SizedBox(
              width: 300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Image.asset("assets/${sandwich["image"]}",fit: BoxFit.cover,),
                  ),
                  SizedBox(height: 5,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${sandwich["title"]}",style: TextStyle(fontWeight: FontWeight.bold),),
                          Text("\$5 Delivery Fee 20 - 40 min",style: TextStyle(color: Colors.grey.shade700),),
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 20),
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(color: Colors.grey.shade300,shape: BoxShape.circle),
                        child: Center(
                          child: Text("${sandwich["rating"]}"),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );}

  _switchPopularCategoryOnSelectedIndex(int index){
    switch(index){
      case 0 :{
        return _builderPopularBurgerList();
      }case 1 :{
      return _builderPopularPizzaList();
    }case 2 :{
      return _builderPopularSandwichList();
    }
    }
}
    _builderPopularBurgerList(){
  return SizedBox(
    height: 200,
    child: ListView(
      scrollDirection: Axis.horizontal,
      children: 
        BURGER_POPULAR_CATEGORY_LIST.map((burger){
         return SizedBox(
           width: 180,
           child: Column(
             children: [
               Stack(
                 children: [
                   Container(
                     decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(5),
                     ),
                     child: Image.asset("assets/${burger["image"]}"),
                   ),
                   Positioned(bottom: 20,right: 20,
                       child: Container(
                         width: 50,
                         height: 50,
                         decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: AppColors.redColor),
                         child: Center(
                           child: Text("\$5",style: TextStyle(color: AppColors.whiteColor,fontWeight: FontWeight.bold,fontSize: 16),),
                         ),
                       ),
                   ),
                 ],
               ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Expanded(child: Padding(padding: EdgeInsets.only(left: 8),
                   child: Text("${burger["title"]}",overflow: TextOverflow.ellipsis,style: TextStyle(fontWeight: FontWeight.bold),),
                   ),
                   ),
                   Padding(padding: EdgeInsets.only(right: 10),
                   child: Row(
                     children: [
                       Icon(Icons.start,color: Colors.amber,),
                       Text("${burger["rating"]}"),
                     ],
                   ),
                   ),
                 ],
               )
             ],
           ),
         );
        }).toList()
    ),
  );
    }
  _builderPopularPizzaList(){
    return SizedBox(
      height: 200,
      child: ListView(
          scrollDirection: Axis.horizontal,

          children:
          PIZZA_POPULAR_CATEGORY_LIST.map((burger){
            return SizedBox(
              width: 180,
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Image.asset("assets/${burger["image"]}"),
                      ),
                      Positioned(bottom: 20,right: 20,
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: AppColors.redColor),
                          child: Center(
                            child: Text("\$5",style: TextStyle(color: AppColors.whiteColor,fontWeight: FontWeight.bold,fontSize: 16),),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Padding(padding: EdgeInsets.only(left: 8),
                        child: Text("${burger["title"]}",overflow: TextOverflow.ellipsis,style: TextStyle(fontWeight: FontWeight.bold),),
                      ),
                      ),
                      Padding(padding: EdgeInsets.only(right: 10),
                        child: Row(
                          children: [
                            Icon(Icons.start,color: Colors.amber,),
                            Text("${burger["rating"]}"),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          }).toList()
      ),
    );
  }
  _builderPopularSandwichList(){
    return SizedBox(
      height: 200,
      child: ListView(
          scrollDirection: Axis.horizontal,
          children:
          SANDWICH_POPULAR_CATEGORY_LIST.map((burger){
            return SizedBox(
              width: 180,
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Image.asset("assets/${burger["image"]}"),
                      ),
                      Positioned(bottom: 20,right: 20,
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: AppColors.redColor),
                          child: Center(
                            child: Text("\$5",style: TextStyle(color: AppColors.whiteColor,fontWeight: FontWeight.bold,fontSize: 16),),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Padding(padding: EdgeInsets.only(left: 8),
                        child: Text("${burger["title"]}",overflow: TextOverflow.ellipsis,style: TextStyle(fontWeight: FontWeight.bold),),
                      ),
                      ),
                      Padding(padding: EdgeInsets.only(right: 10),
                        child: Row(
                          children: [
                            Icon(Icons.start,color: Colors.amber,),
                            Text("${burger["rating"]}"),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          }).toList()
      ),
    );
  }
  }

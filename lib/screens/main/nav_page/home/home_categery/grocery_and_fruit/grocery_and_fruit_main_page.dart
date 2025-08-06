import 'package:flutter/material.dart';
import 'package:food_delevry_app/data/food_prime_data.dart';
import 'package:food_delevry_app/screens/main/nav_page/home/home_categery/food/food_detail_page.dart';
import 'package:food_delevry_app/theme/style.dart';

import '../../../../../../widgets/search_widget.dart';
import '../../../../../search/search_page.dart';

class GroceryAndFruitMainPage extends StatefulWidget {
  const GroceryAndFruitMainPage({super.key});

  @override
  State<GroceryAndFruitMainPage> createState() => _GroceryAndFruitMainPageState();
}

class _GroceryAndFruitMainPageState extends State<GroceryAndFruitMainPage> {
  int _currentSelectedCategory = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0,backgroundColor: AppColors.whiteColor,
      leading: GestureDetector(
        onTap: (){
          Navigator.pop(context);
        },
        child: Icon(Icons.arrow_back_ios,color: Colors.black,),
      ),
      ),
      body:  Container(
        margin: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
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
                    tittle: "Fruits",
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
                    tittle: "Vegetables",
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
                    tittle: "Kitchen",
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
            _switchCategoryOnSelectedIndex(_currentSelectedCategory),
          ],
        ),
      )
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
  _switchCategoryOnSelectedIndex(int index){
    switch(index){
      case 0 :{
        return _buildFruitsGridView();
      }case 1 :{
        return _buildVegatablesGridView();
      }case 2 :{
        return _buildKitchenDridView();
      }
    }
  }
  _buildFruitsGridView(){
    return Expanded(child: GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,childAspectRatio: 0.8),
    children:
      FRUIT_CATEGORY_LIST.map((e){
        return GestureDetector(onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>FoodDetailPage(data: e)));},
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                child: Stack(
                  children: [
                    Image.asset("assets/${e["image"]}",
                    fit: BoxFit.cover,),
                    Positioned(bottom: 20,
                        right: 20,
                        child:
                        Container(height: 20,width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppColors.redColor,
                        ),
                          child: Center(
                            child: Text("${e["price"]}",
                            style: TextStyle(color: AppColors.whiteColor),),
                          ),
                        )
                    ),
                  ],
                ),
              ),
              Text("${e["title"]}")
            ],
          ),
        );
      }).toList()


      ));
  }
  _buildVegatablesGridView(){
    return Expanded(child: GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,childAspectRatio: 0.8),
        children:
        VEGETABLES_CATEGORY_LIST.map((e){
          return GestureDetector(onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>FoodDetailPage(data: e)));
          },
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                  child: Stack(
                    children: [
                      Image.asset("assets/${e["image"]}",
                        fit: BoxFit.cover,),
                      Positioned(bottom: 20,
                          right: 20,
                          child:
                          Container(height: 20,width: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.redColor,
                            ),
                            child: Center(
                              child: Text("${e["price"]}",
                                style: TextStyle(color: AppColors.whiteColor),),
                            ),
                          )
                      ),
                    ],
                  ),
                ),
                Text("${e["title"]}")
              ],
            ),
          );
        }).toList()


    ));
  }
  _buildKitchenDridView(){
    return Expanded(child: GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,childAspectRatio: 0.8),
        children:
        KITCHEN_CATEGORY_LIST.map((e){
          return GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>FoodDetailPage(data: e)));

            },
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                  child: Stack(
                    children: [
                      Image.asset("assets/${e["image"]}",
                        fit: BoxFit.cover,),
                      Positioned(bottom: 20,
                          right: 20,
                          child:
                          Container(height: 20,width: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.redColor,
                            ),
                            child: Center(
                              child: Text("${e["price"]}",
                                style: TextStyle(color: AppColors.whiteColor),),
                            ),
                          )
                      ),
                    ],
                  ),
                ),
                Text("${e["title"]}")
              ],
            ),
          );
        }).toList()


    ));
  }
}

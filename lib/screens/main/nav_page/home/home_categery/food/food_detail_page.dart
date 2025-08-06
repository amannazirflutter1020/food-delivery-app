import 'package:flutter/material.dart';
import 'package:food_delevry_app/theme/style.dart';
import 'package:food_delevry_app/widgets/button_container_widget.dart';

class FoodDetailPage extends StatefulWidget {
  final Map<String,String> data;
  const FoodDetailPage({super.key, required this.data});

  @override
  State<FoodDetailPage> createState() => _FoodDetailPageState();
}

class _FoodDetailPageState extends State<FoodDetailPage> {

int _quantity = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: AppColors.whiteColor,
      leading: GestureDetector(
        onTap: (){
          Navigator.pop(context);
        },
        child: Icon(Icons.arrow_back_ios,color: Colors.black,),
      ),
      ),
      bottomNavigationBar: _bottomWidget(),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height *0.25,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
              ),
              child: Image.asset("assets/${widget.data["image"]}",fit: BoxFit.fill,),
            ),
            SizedBox(height: 15,),
            _selectQuantityWidget(),
            SizedBox(height: 15,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${widget.data["title"]}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                Row(
                  children: [
                    Icon(Icons.star,color: Colors.amber,),
                    SizedBox(width: 5,),
                    Text("${widget.data["rating"]}")
                  ],
                )
              ],
            ),
            SizedBox(height: 10,),
            Text("Chicken breast, fresh fries, baked potato wedges."),
            SizedBox(width: 10,),
            Row(
              children: [
                Icon(Icons.calendar_today,color: AppColors.primaryColor,),
                SizedBox(width: 10,),
                Text("FREE delivery sunday, October 23 2.00 PM")
              ],
            ),
            SizedBox(height: 15,),
            Row(
              children: [
                Icon(Icons.location_on,color: AppColors.primaryColor,),
                SizedBox(width: 10,),
                Text("Deliver to New York 10001"),
              ],
            )
          ],
        ),
      ),
    );
  }
  _selectQuantityWidget(){
    return Center(
      child: Container(
        width: 130,
        height: 40,
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.lightGreyColor,
          boxShadow:[
            BoxShadow(
              offset: Offset(0, 3),
              spreadRadius: 1.5,
              color: Colors.grey.shade400
            )
          ]
        ),
        child: Row(
          children: [
            GestureDetector(onTap: _decrementQusntity,child: Icon(Icons.remove_outlined),),
            SizedBox(width: 10),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(2)
              ),
              child: Center(
                child: Text("$_quantity",style: TextStyle(fontSize: 15,color: AppColors.whiteColor),),
              ),
            ),
            SizedBox(height: 10,),
            GestureDetector(onTap: _incremantQuantity,child: Icon(Icons.add),)
          ],
        ),
      ),
    );
  }
_incremantQuantity(){
    setState(() {
      _quantity ++;
    });
}
_decrementQusntity(){
    setState(() {
      if(_quantity>1){
        _quantity --;
      }
    });
}
  _bottomWidget(){
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.only(topRight: Radius.circular(30),topLeft: Radius.circular(30)),boxShadow: [
          BoxShadow(
            offset: Offset(5, -2),
            color: Colors.grey.shade300,
            spreadRadius: 1.5,
            blurRadius: 10,
          )
      ]
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 40,vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Total\$23",style: TextStyle(fontSize: 16),),
            ButtonContainerWidget(
              width: 150,height: 40,
                title: "Add to cart",
            onTap: (){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Item add in cart")));
                Navigator.pop(context);
            },
            ),

          ],
        ),
      ),
    );
  }
}

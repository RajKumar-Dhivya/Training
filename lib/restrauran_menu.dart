import 'package:flutter/material.dart';
 
void main() {
  runApp(const MainApp());
}
 
class MainApp extends StatelessWidget {
  const MainApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home:  Scaffold(
        appBar:AppBar(
          title: Text("Eshukutty Restaurant Menu",
          style: TextStyle(
            color: Colors.white
          ),
          ),  
           backgroundColor:Colors.redAccent,
           centerTitle:false,        
          ),
          body: ListView(
            children: [
              Container(
            decoration: BoxDecoration(color:Colors.white,boxShadow:[
              BoxShadow(blurRadius:5,spreadRadius:2,color:Colors.black12,offset: Offset(0,2)
              )
            ],
            borderRadius:BorderRadius.circular(10)),
            height: 90,
            width: double.infinity,
            margin:EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child:Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:MainAxisAlignment.center,
              children: [
            Text("Chicken Biryani",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
            Text("Delicious Chicken Biryani with spices"),
            Text("149.99",style: TextStyle(fontWeight: FontWeight.bold))
            ],
            )
          ),
          Container(
            decoration: BoxDecoration(color:Colors.white,boxShadow:[
              BoxShadow(blurRadius:5,spreadRadius:2,color:Colors.black12,offset: Offset(0,2)
              )
            ],
            borderRadius:BorderRadius.circular(10)),
            height: 90,
            width: double.infinity,
            margin:EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child:Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:MainAxisAlignment.center,
              children: [
            Text("Mutton Biryani",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
            Text("Delicious Mutton Biryani with spices"),
            Text("199.99",style: TextStyle(fontWeight: FontWeight.bold))
            ],
            )
          ),
          Container(
            decoration: BoxDecoration(color:Colors.white,boxShadow:[
              BoxShadow(blurRadius:5,spreadRadius:2,color:Colors.black12,offset: Offset(0,2)
              )
            ],
            borderRadius:BorderRadius.circular(10)),
            height: 90,
            width: double.infinity,
            margin:EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child:Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:MainAxisAlignment.center,
              children: [
            Text("Veg Biryani",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
            Text("Delicious Veg Biryani with spices"),
            Text("109.99",style: TextStyle(fontWeight: FontWeight.bold))
            ],
            )
          ),Container(
            decoration: BoxDecoration(color:Colors.white,boxShadow:[
              BoxShadow(blurRadius:5,spreadRadius:2,color:Colors.black12,offset: Offset(0,2)
              )
            ],
            borderRadius:BorderRadius.circular(10)),
            height: 90,
            width: double.infinity,
            margin:EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child:Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:MainAxisAlignment.center,
              children: [
            Text("Chicken Thoku Biryani",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
            Text("Delicious Chicken Thoku Biryani with spices"),
            Text("159.99",style: TextStyle(fontWeight: FontWeight.bold))
            ],
            )
          ),Container(
            decoration: BoxDecoration(color:Colors.white,boxShadow:[
              BoxShadow(blurRadius:5,spreadRadius:2,color:Colors.black12,offset: Offset(0,2)
              )
            ],
            borderRadius:BorderRadius.circular(10)),
            height: 90,
            width: double.infinity,
            margin:EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child:Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:MainAxisAlignment.center,
              children: [
            Text("Chilly Biryani",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
            Text("Delicious Chilly Biryani with spices"),
            Text("149.99",style: TextStyle(fontWeight: FontWeight.bold))
            ],
            )
          ),Container(
            decoration: BoxDecoration(color:Colors.white,boxShadow:[
              BoxShadow(blurRadius:5,spreadRadius:2,color:Colors.black12,offset: Offset(0,2)
              )
            ],
            borderRadius:BorderRadius.circular(10)),
            height: 90,
            width: double.infinity,
            margin:EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child:Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:MainAxisAlignment.center,
              children: [
            Text("Mushroom Biryani",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
            Text("Delicious Mushroom Biryani with spices"),
            Text("129.99",style: TextStyle(fontWeight: FontWeight.bold))
            ],
            )
          ),Container(
            decoration: BoxDecoration(color:Colors.white,boxShadow:[
              BoxShadow(blurRadius:5,spreadRadius:2,color:Colors.black12,offset: Offset(0,2)
              )
            ],
            borderRadius:BorderRadius.circular(10)),
            height: 90,
            width: double.infinity,
            margin:EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child:Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:MainAxisAlignment.center,
              children: [
            Text("Mt Biryani",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
            Text("Delicious Mt Biryani with spices"),
            Text("99.99",style: TextStyle(fontWeight: FontWeight.bold))
            ],
            )
          )
            ]
          )
        ),
    );
  }
}
 
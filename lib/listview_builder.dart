import 'package:flutter/material.dart';

void main () {
  runApp (NewApp());
}

class NewApp extends StatefulWidget{
  const NewApp({super.key});

  
  @override
  State<StatefulWidget> createState() {
    return NewAppState();
}
}

class NewAppState extends State<NewApp>{

  List<String> Fruit =["JackFruit","Kulfii","Blur Berri","IceApple"];
 
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text("List View Button"),),
      body: ListView.builder(
        itemCount: Fruit.length,
        itemBuilder: (context, index) {
          return Text(Fruit[index]);
        },
      ),
    ),
   );
  }
}
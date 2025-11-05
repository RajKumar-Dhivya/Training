import 'package:flutter/material.dart';

void main(){
  runApp(SecondApp());
}

class SecondApp extends StatefulWidget{
  const SecondApp({super.key});

  @override
  State<StatefulWidget> createState() {
  return SecondAppState();
  }
}

class SecondAppState extends State<SecondApp>{

String name ="Raj";

@override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
        appBar:AppBar(title: Text("Change the name")),
        body:Column(
          children: [Text(name),MaterialButton(
            child: Text("Change name"),
            onPressed: () {
              setState(() {
                name= "Kumar";
              });
            },
          )],
        )
      )
    );
  }
}

// class Mainapp extends StatelessWidget{

// String displaytext ="Raj";

// @override
//   Widget build(BuildContext context) {
//  return MaterialApp(
//   home: Scaffold(
//     appBar:AppBar(title:Text("Change Hi to Bye")),
//     body:Column(
//       children: [Text(displaytext),MaterialButton(
//         child:Text("Click Me"),
//         onPressed:() {
//           print(displaytext);
//         print("Hello");
//       },)],
//   )
//  ));
//   }
// }
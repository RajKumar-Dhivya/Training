import 'package:flutter/material.dart';


void main(){
  runApp (MainApp());
}

class MainApp extends StatelessWidget{
  MainApp({super.key});
  double Size = 0;

  @override
  Widget build(BuildContext context) {

    Size = MediaQuery.of(context).size.width/5;

    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children:[
            Container(
              alignment: Alignment.bottomRight,
              child: Text("50", style: TextStyle(color: Colors.white,fontSize:100)),
            ),
            Column(
              children: [
                Row(
                  children: [
                    calcButton ("7",Colors.white38),
                    calcButton ("8",Colors.white38),
                    calcButton ("9",Colors.white38),
                    calcButton ("/",Colors.orange)
                  ],
                ),

                Row(
                  children: [
                    calcButton ("4",Colors.white38),
                    calcButton ("5",Colors.white38),
                    calcButton ("6",Colors.white38),
                    calcButton ("*",Colors.orange)
                  ],
                ),

                Row(
                  children: [
                    calcButton ("1",Colors.white38),
                    calcButton ("2",Colors.white38),
                    calcButton ("3",Colors.white38),
                    calcButton ("-",Colors.orange)
                  ],
                ),

                Row(
                  children: [
                    calcButton ("0",Colors.white38),
                    calcButton (".",Colors.white38),
                    calcButton ("=",Colors.white38),
                    calcButton ("+",Colors.orange)
                  ],
                )

              ],
            )
            
          ],
        ),
      )
    );
  }
Widget calcButton (String text, Color bgColor){
  return Container(
                      decoration: BoxDecoration(
                        color: bgColor,
                      borderRadius: BorderRadius.circular(100)
                      ),
                      child:  Text(text,
                      style: TextStyle(color: Colors.white, fontSize:30)
                      ),
                      alignment: Alignment.center,
                      margin: EdgeInsets.all(10),
                      height: Size,
                      width: Size,
                    );
}

}
import 'package:flutter/material.dart';


void main(){
  runApp(MaterialApp(home: MainPage()));
}

class MainPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Center(     
      child: Column(       
        children: [
          Container(
            color: Colors.blueAccent,
            height: MediaQuery.of(context).size.height/2,
            width:  double.infinity,
            child: Center(
              child: MaterialButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>GamePage()));
              },
              color: Colors.white,
              height: 150,
              minWidth: 150,
              child: Text("Start"),
              shape: CircleBorder(),
              ),
            ),
          ),
          Container(
            color: Colors.redAccent,
            height: MediaQuery.of(context).size.height/2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>GamePage()));
              },
              color: Colors.white,
              height: 150,
              minWidth: 150,
              child:Text("Start"),
              shape: CircleBorder() 
              ),
            ),
          )
        ],
      ),
      )
    );
  }
}


class GamePage extends StatefulWidget{
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            MaterialButton(onPressed: () {
              
            },
            padding: EdgeInsets.zero,
              child: Container(
                color: Colors.blueAccent,
                height: MediaQuery.of(context).size.height/2,
                width: double.infinity,
                alignment: Alignment.topLeft,
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Expanded(child: 
                    Text("Player A")),
                    Text("150")
                  ],
                )
              ),
            ),
            MaterialButton(onPressed: () {
              
            },
            padding: EdgeInsets.zero,
              child: Container(
                color: Colors.redAccent,
                height: MediaQuery.of(context).size.height/2,
                width: double.infinity,
                alignment: Alignment.bottomLeft,
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Expanded(child: Text("Player B")),
                    Text("150")
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget{

int score = 0;
String winner ="";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("Game Over", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            Text(score.toString(), style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            Text(winner, style: TextStyle(fontSize: 25)),
            MaterialButton(onPressed: (){
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text("Restart"),
            color: Colors.white,)
          ],
        ),
      ),
    );
  }
}
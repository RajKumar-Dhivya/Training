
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

double blueCardHeight = 0;
double redCardHeight = 0;
bool inisitialize = false;
int PlayerA_Score = 0;
int PlayerB_Score = 0;


  @override
  Widget build(BuildContext context) {
    
    if(inisitialize==false){
      blueCardHeight =MediaQuery.of(context).size.height/2;
      redCardHeight =MediaQuery.of(context).size.height/2;
      inisitialize =true;
    }


    return Scaffold(
      body: Center(
        child: Column(
          children: [
            MaterialButton(onPressed: () {
              setState(() {
                blueCardHeight = blueCardHeight + 30;
                redCardHeight = redCardHeight - 30;
                PlayerA_Score = PlayerA_Score + 5;
                
              });
              double WinnerHeight = MediaQuery.of(context).size.height - 60;
              if(blueCardHeight > WinnerHeight){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> ResultPage(PlayerA_Score, "PLAYER A WON")));
              }
            },
            padding: EdgeInsets.zero,
              child: Container(
                color: Colors.blueAccent,
                height: blueCardHeight,
                width: double.infinity,
                alignment: Alignment.topLeft,
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Expanded(child: 
                    Text("Player A",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)),
                    Text(PlayerA_Score.toString(), style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),)
                  ],
                )
              ),
            ),
            MaterialButton(onPressed: () {
              setState(() {
                redCardHeight = redCardHeight + 30;
                blueCardHeight = blueCardHeight - 30;
                PlayerB_Score = PlayerB_Score + 5;
                

              });
             double ScreenHeight = MediaQuery.of(context).size.height;
             double WinnerHeight = ScreenHeight - 60;
             if(redCardHeight > WinnerHeight){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> ResultPage(PlayerB_Score,"PLAYER B WON")));
             }
            },
            padding: EdgeInsets.zero,
              child: Container(
                color: Colors.redAccent,
                height: redCardHeight,
                width: double.infinity,
                alignment: Alignment.bottomLeft,
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Expanded(child: Text("Player B", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),)),
                    Text(PlayerB_Score.toString(), style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold))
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
ResultPage(this.score, this.winner);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: winner == "PLAYER A WON" ? Colors.blueAccent : Colors.redAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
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
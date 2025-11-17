import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: mainPage()
  ));
}

class mainPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Main Page"),
        centerTitle: true,
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: MaterialButton(
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => secondPage("Hai","Welocome to Second Page")));
      },
      color: Colors.blue,
      child: Text("Go to Second Page"),
      ),
    );

  }
}

class secondPage extends StatelessWidget{
  
  String label = "";
  String Second_label = "";

  secondPage(this.label,this.Second_label);
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Page"),
        backgroundColor: Colors.green,
        centerTitle: true
      ),
      body: Center(
        child:  Column(
        children: [
          Text(label),
          Text(Second_label),
          MaterialButton(onPressed: (){
            Navigator.pop(context);
          },
          color: Colors.blue,
          child: Text("Back to Main Page")),
        ],
      ),)
    );
  }
}
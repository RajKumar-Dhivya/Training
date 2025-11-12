import 'package:flutter/material.dart';

void main (){
  runApp(MaterialApp(
    home: mainPage(),
  ));
}

class mainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Main Page"),
        centerTitle: true,
      ),
      body: MaterialButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>secondPage("Hello world","Hai")));
        },
        color: Colors.blue,
        child: Text("Go to Second Page"),
      ),
    );
  }
}

class secondPage extends StatefulWidget {

  String label ="";
  String valuetwo ="";

  secondPage(this.label,this.valuetwo);

  @override
  State<secondPage> createState() => _secondPageState();
}

class _secondPageState extends State<secondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Page"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Center(
      child: Column(
        children: [
          Text(widget.label),
          Text(widget.valuetwo),
        MaterialButton(
          onPressed: (){
            Navigator.pop(context);
          },
          color: Colors.red,
          child: Text("Go Back (POP)"),
          )
        ],
      ),
      ),
    );
  }
}
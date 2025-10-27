import 'package:flutter/material.dart';

void main(){
  runApp(ToDoList());
}

class ToDoList extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return ToDoListState();
  }
}

class ToDoListState extends State<ToDoList>{

  List<String> tasklist=["1","2","3"];
@override
  Widget build(BuildContext context) {
   return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: Text("To Do List"),
        backgroundColor: Colors.blue,
        centerTitle:false,
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    label: Text("Enter a task")
                  )
                )
              ),
              MaterialButton(
                color: Colors.white,
                height:50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Text("Click to Add"),
                onPressed: (){
                setState(() {
                  tasklist.add("New Task");
                });
              },
              )
            ],
          ),
          Flexible(
            child:ListView.builder(
              itemCount: tasklist.length,
              itemBuilder: (context,index){
                return Row(
                  children: [
                    Expanded(child: Container(
                      padding: EdgeInsets.all(10),
                      child: Text(tasklist[index]),
                    ))
                  ],
                );
              }
              )
          )       
        ],
      ),
    ),
   );
  }
}
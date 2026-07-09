import 'package:flutter/material.dart';

class GridviweScreen extends StatefulWidget {
  const GridviweScreen({super.key});

  @override
  State<GridviweScreen> createState() => _GridviweScreenState();
}

class _GridviweScreenState extends State<GridviweScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Grid View"),centerTitle: true,backgroundColor:Colors.yellow,),
      body: GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,
      mainAxisSpacing: 10,
      crossAxisSpacing:10,
      childAspectRatio: 9/9),
        padding: EdgeInsets.all(20),
        children: [
          Container(
            height: 50,
            width: 50,
            color: Colors.blue,
          ),
          Container(
            height: 50,
            width: 50,
            color: Colors.purpleAccent,
          ),
          Container(
            height: 50,
            width: 50,
            color: Colors.green,
          ),
          Container(
            height: 50,
            width: 50,
            color: Colors.amberAccent,
          ),
          Container(
            height: 50,
            width: 50,
            color: Colors.cyanAccent,
          ),
          Container(
            height: 50,
            width: 50,
            color: Colors.pink,
          ),
          Container(
            height: 50,
            width: 50,
            color: Colors.red,
          ),
          Container(
            height: 50,
            width: 50,
            color: Colors.deepPurpleAccent,
          ),
          Container(
            height: 50,
            width: 50,
            color: Colors.cyan,
          ),
        ],
      ),
    );
  }
}

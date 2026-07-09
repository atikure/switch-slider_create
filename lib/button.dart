import 'package:flutter/material.dart';

class ButtonScreen extends StatefulWidget {
  const ButtonScreen({super.key});

  @override
  State<ButtonScreen> createState() => _ButtonScreenState();
}

class _ButtonScreenState extends State<ButtonScreen> {
  int i = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,title: Text("Buttons"),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$i",style: TextStyle(fontSize: 25),),

            InkWell(
              onTap: (){
                i++;
                setState(() {});
              },
              child: Container(
                height: 200,
                width: 200,
                color: Colors.red,
              ),
            ),

            IconButton(onPressed: (){
              i++;
              setState(() {});
            }, icon: Icon(Icons.star)),
            Divider(),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                ElevatedButton(onPressed: (){
                  i--;
                  setState(() {});
                }, child: Text("_")),

                ElevatedButton(onPressed: (){},
                    onLongPress: (){
                      i *= 5;
                      setState(() {});
                    },
                    child: Text("*")),

                ElevatedButton(onPressed: (){
                  i++;
                  setState(() {});
                }, child: Text("+")),
              ],
            )
          ],
        ),
      ),
    );
  }
}

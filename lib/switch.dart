import 'dart:developer';

import 'package:flutter/material.dart';

class SwitchScreen extends StatefulWidget {
  const SwitchScreen({super.key});

  @override
  State<SwitchScreen> createState() => _SwitchScreenState();
}

class _SwitchScreenState extends State<SwitchScreen> {
  bool switchValue = true;
  double sliderValue = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Switch"),centerTitle: true,backgroundColor: Colors.blue,),
      body: Center(
        child: Column(children: [
          Switch(
              value: switchValue,
              onChanged: (value){
                log("$value");
                switchValue= value;
                setState(() {});

              }
          ),

          SwitchListTile(
            title: Text("Dark Mood"),
              subtitle: Text("If on then set Dark Mood"),
              value: switchValue,
              onChanged: (value){
                switchValue= value;
                setState(() {});
              }
          ),
          Slider(
              value: sliderValue,
              onChanged: (value){
                log("Slider : === $value");
                sliderValue = value;
                setState(() {});
              }),
           ],
        ),
      ),
    );
  }
}

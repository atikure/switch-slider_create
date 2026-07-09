import 'package:flutter/material.dart';

class GridviewBuilderScreen extends StatefulWidget {
  const GridviewBuilderScreen({super.key});

  @override
  State<GridviewBuilderScreen> createState() => _GridviewBuilderScreenState();
}

class _GridviewBuilderScreenState extends State<GridviewBuilderScreen> {
  List f = [
      {
        "name": "Apple",
        "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTK8AiqkM4myO8foedtFppnIBN2pYu3i6zgUvswKWKjJg&s=10",
        "weight": "180g"
      },
      {
        "name": "Banana",
        "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKDFFxMlyIbyga2yvJpDkqCBD1sVJHzRY4c-hMLMggEQ&s=10",
        "weight": "120g"
      },
      {
        "name": "Orange",
        "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTyWojjxk7iFw1KAD88W1W91HrEroq5hSgTXCsNG6-8IQ&s=10",
        "weight": "200g"
      },
      {
        "name": "Mango",
        "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ2HGhdyMySaxcTlACSo7-bDFk8WVUXaH1raChHF-Swug&s=10",
        "weight": "300g"
      },
      {
        "name": "Pineapple",
        "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSn3d4V139-ImF2zesGu0HzOgzSlr1HRZ7CXY5d2UpYPQ&s=10",
        "weight": "100g"
      },
      {
        "name": "Strawberry",
        "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSArF7MDsFZHJl-IqG8z__OhslCKgGUmYzlBwttYog-NQ&s=10",
        "weight": "20g"
      },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fruits"), centerTitle: true,
        backgroundColor: Colors.blue,),
      body: GridView.builder(
        itemCount: f.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: .70,
        ),
        itemBuilder: (context, index) {
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(color: Colors.brown),
            ),
            child: Column(
              children: [
                Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage("${f[index]["image"]}"),
                      ),
                    ),
                  ),
                Expanded(child: Column(
                  children: [
                    Text("${f[index]["name"]}",
                      overflow: TextOverflow.ellipsis,
                      style:
                      TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                  ),
                    Text("${f[index]["weight"]}"),
                    ElevatedButton(onPressed: (){},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey
                        ),
                        child: Text("15% Off",style: TextStyle(color: Colors.white),)),
                  ],
                )),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: Stack(
                    children: [
                      Positioned(
                        right: 10,
                        top: -4,
                        child: IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.blueGrey,
                          ),
                          onPressed: () {},
                          icon: const Icon(Icons.add),color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

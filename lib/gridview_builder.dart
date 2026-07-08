import 'package:flutter/material.dart';

class GridviewBuilderScreen extends StatefulWidget {
  const GridviewBuilderScreen({super.key});

  @override
  State<GridviewBuilderScreen> createState() => _GridviewBuilderScreenState();
}

class _GridviewBuilderScreenState extends State<GridviewBuilderScreen> {
  List c =[
    {
      "name": "Electronics",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStZ6K9d2yF0PGlRwPdTeo8hR2reGpw5ss3JlcoQyP_nQ&s=10"
    },
    {
      "name": "Fashion",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS4KvPIEgSCDxEbEyrbrNrgGyINUep9SO2daYLXPJNXWQ&s=10"
    },
    {
      "name": "Home & Kitchen",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCcI4-kEFeCUOWpDD_z9AQHs1pMjqsHHZ49RAVaedIWA&s=10"
    },
    {
      "name": "Beauty",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgscpmHbucAAmKbOyoWA9vlpRWQwD2abue8oWve8IeHg&s=10"
    },
    {
      "name": "Sports",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTputjWTJuB7Ic5sazNNKKZF9hO6hqJEoK_T03AQmkrrg&s=10"
    },
    {
      "name": "Books",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSH-2L3FUt7tln_QwfgMHkf4QS9wltik9bVH4bRe6gyqw&s=10"
    },
    {
      "name": "Toys",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAO5cLEfa19jBbMamixuwACaQuiJ-JgF7I8h3461SHJg&s=10"
    },
    {
      "name": "Groceries",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKNi7Y3Psr_OJCE1ayaZiNr2VNTVcwi8Uz6w20FfwG1g&s=10"
    },
    {
      "name": "Furniture",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSc2o8GeqUxRbOMMroDRLlG4KzE-2H42vlpAkJm-oddEA&s=10"
    },
    {
      "name": "Automotive",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTk537hMbYGRJZCbwttLWcHBLULW8XYvbrC4JHsyuAxDw&s=10"
    },
    {
      "name": "Health",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTdGP2H6htdEwXN_JPRxWwa43c5SYHtyHgZ5abON2WIg&s=10"
    },
    {
      "name": "Pet Supplies",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShGt8UGbuhkOecEQOCB8NR_A8ogkVQQYfiAUopgng2XA&s=10"
    },
    {
      "name": "Jewelry",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGumwDUVfv8SajecOWfsEdbi_7VpqKDCY7hNz4o_Q4fg&s=10"
    },
    {
      "name": "Office Supplies",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFlidUEBRZkz1ZoNdssn_ZyYu5jqWsBcvv7LJNC3uNIw&s=10"
    },
    {
      "name": "Baby & Kids",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYvZ-WEOiPMybFdKCkbJUglitf-bvFPpZsW5kl3Yf8Kw&s=10"
    }
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Grid View Builder"),centerTitle: true,),
      body: GridView.builder(itemCount: c.length, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: .9,
      ),
          itemBuilder: (context, index){
            return Column(
              children: [
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: NetworkImage("${c[index]["image"]}"))
                  ),
                ),
                Text("${c[index]["name"]}", overflow: TextOverflow.ellipsis,
                ),
              ],
            );
          }
      ),
    );
  }
}

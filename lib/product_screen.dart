import 'package:flutter/material.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List p=[
    {
      "id": 1,
      "name": "Samsung S26 Ultra ",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTt8zZtJhW2q_J_wwgCajpPI9H5fe1Ji1OMi8lgvTyd0w&s=10",
      "brand": "Samsung",
      "category": "Electronics",
      "regularPrice": 100,
      "discountPrice": 887.99
    },
    {
      "id": 2,
      "name": "Bluetooth Headphones",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYQuIpQ_ueKR132mdQzx-SldzkizDg0aboBXE3dtEX9A&s=10",
      "brand": "SoundMax",
      "category": "Electronics",
      "regularPrice": 59.99,
      "discountPrice": 49.99
    },
    {
      "id": 3,
      "name": "Running Shoes",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaGZAi6B-umtfKTVBzTsj5MAblAikHm2z56P4iy4Q1ZA&s=10",
      "brand": "Nike",
      "category": "Footwear",
      "regularPrice": 89.99,
      "discountPrice": 69.99
    },
    {
      "id": 4,
      "name": "Black T-Shirt",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjvThhuFyQbnuPqyd9Dnh59fspZUdGFD9eh-LVGsuhug&s=10",
      "brand": "Easy",
      "category": "Clothing",
      "regularPrice": 19.99,
      "discountPrice": 14.99
    },
    {
      "id": 5,
      "name": "Wave Smart Watch",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ97GiBP42rRk_d-Xfera4FxKAyVYkc7V7tpGVm5kf_lg&s=10",
      "brand": "TechTime",
      "category": "Wearables",
      "regularPrice": 129.99,
      "discountPrice": 99.99
    },
    {
      "id": 6,
      "name": "Backpack",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcReIwIk1wqy9firi_mk-WzHQEK3tDrSbhbDMRym1chfJA&s=10",
      "brand": "TravelPro",
      "category": "Bags",
      "regularPrice": 49.99,
      "discountPrice": 39.99
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Screen"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: 6,
        itemBuilder: (context, index){
          return Card(
        child: SizedBox(
          height: 150,
          width: double.infinity,
          child: Row(
            children: [
              Container(
                height: 140,
                width: 130,
                decoration: BoxDecoration(
                    image: DecorationImage(fit: BoxFit.fill, image: NetworkImage("${p[index]["image"]}"))
                ),
              ),
              SizedBox(width: 10,),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    Text("${p[index]["name"]}",style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 20),
                    ),
                    Row(
                      children: [
                        Text("Brand : ${p[index]["brand"]}",style: TextStyle(fontSize: 15),),
                      ],
                    ),
                    Text("Category : ${p[index]["category"]}",style: TextStyle(fontSize: 15),),
                    Row(
                      children: [
                        Text("\$${p[index]["discountPrice"]}",style: TextStyle(color: Colors.black,fontSize: 12),
                        ),
                        SizedBox(width: 10,),
                        Text("\$${p[index]["regularPrice"]}",style: TextStyle( decoration: TextDecoration.lineThrough , color: Colors.black, fontSize: 12),
                        ),

                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
        }
      ),
    );
  }
}

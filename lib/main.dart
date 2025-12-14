import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


class HomeScreen extends StatefulWidget{

  @override
  _HomeScreenState createState() =>_HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen>{
  
  Future<void> fetchProducts() async {
  final response = await http.get(Uri.parse('https://fakestoreapi.com/products?limit=10'));
  
  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    setState(() {
      products = data.map((item) => {
        "title": item["title"],
        "price": item["price"],
        "category": item["category"],
        "image": item["image"],
        "rating": item["rating"]["rate"]
      }).toList();
    });
  } else {
    print("Failed to load products");
  }
}
  @override
  void initState(){
    super.initState();
     fetchProducts();
  }
  List<Map<String, dynamic>> products = [
  {
    "title": "Bag",
    "price": 1099,
    "category": "Fashion",
    "image": "https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg"
  },
  {
    "title": "T-Shirt",
    "price": 499,
    "category": "Clothing",
    "image": "https://fakestoreapi.com/img/71li-ujtlUL._AC_UX679_.jpg"
  }
];
  
  Widget build(BuildContext content){
    return Scaffold(
        appBar:AppBar(
          title:Text("My Products",style: TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 20,),),
           backgroundColor: Colors.teal,
        ),
        body: ListView.builder(
  itemCount: products.length,
  itemBuilder: (context, index) {
    return Center(
      child: Padding(
    padding: EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: 300,
        child: Card(
          elevation: 5, // adds shadow
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10), // rounded corners
  ),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(products[index]["title"]),
                SizedBox(height: 8),
                Text(
  "₹ ${products[index]["price"]}",
  style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.green,
  ),
),

               SizedBox(height: 8),
                Text(products[index]["category"]),
                SizedBox(height: 8),
                SizedBox(height: 8),
                Text("Rating: ${products[index]["rating"]} ⭐"),
                Image.network(
                  products[index]["image"],
                  height: 150,
                ),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  },
),

);
  }
}
void main() {
  runApp(
    MaterialApp(
      home: HomeScreen(),
    ),
  );
}

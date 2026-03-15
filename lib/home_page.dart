import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {

  final List<Map<String, dynamic>> foods = [
    {
      "name": "Butter Chicken",
      "price": 24000,
      "image": "https://www.cookingclassy.com/wp-content/uploads/2021/01/butter-chicken-4.jpg"
    },
    {
      "name": "Sushi Platter",
      "price": 64000,
      "image": "https://imagedelivery.net/9lr8zq_Jvl7h6OFWqEi9IA/05aba07b-2e04-4bb4-9b85-f56e4a97ff00/public"
    },
    {
      "name": "Tacos",
      "price": 15600,
      "image": "https://www.samtell.com/hs-fs/hubfs/Blogs/Four-Scrumptous-Tacos-Lined-up-with-ingredients-around-them-1.jpg?width=1800&name=Four-Scrumptous-Tacos-Lined-up-with-ingredients-around-them-1.jpg"
    },
    {
      "name": "Thai Iced Tea",
      "price": 7000,
      "image": "https://theforkedspoon.com/wp-content/uploads/2018/06/Thai-Tea-Recipe-6.jpg"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hello, Nugraha Rahmat!"),
        backgroundColor: Color(0xFFF57C00),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              decoration: InputDecoration(
                hintText: "Search meals...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
            ),

            SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Chef Specials",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 10),

            Expanded(
              child: GridView.builder(
                itemCount: foods.length,
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.8),
                itemBuilder: (context, index) {

                  var food = foods[index];

                  return Card(
                    elevation: 4,
                    child: Column(
                      children: [
                        Image.network(
                          food["image"],
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(height: 10),

                        Text(
                          food["name"],
                          style: TextStyle(
                              fontWeight: FontWeight.bold),
                        ),

                        Text("\Rp.${food["price"]}"),

                        SizedBox(height: 5),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFF57C00)),
                          onPressed: () {},
                          child: Text("Add"),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
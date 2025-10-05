import 'package:flutter/material.dart';
import 'package:kohiya/SignIn.dart';
import 'DrinkDetailPage.dart';
import 'My_Orders.dart';

void main() {
  runApp(MaterialApp(home: MainPage(),));
}

class MainPage extends StatelessWidget {
  // List for the drinks
  final List<Map<String, dynamic>> drinks = [
    {
      "name": "Iced Americano",
      "image": "assets/kohiyaImages/IcedAmericano.jpg",
      "description": "Double espresso and water,\n served cold",
      "price": "3.75 JOD",
    },
    {
      "name": "Iced Spanish Latte",
      "image": "assets/kohiyaImages/Spanish.jpg",
      "description": "Double espresso with condensed\nmilk, served cold",
      "price": "3.75 JOD",
    },
    {
      "name": "Hot Cappucino",
      "image": "assets/kohiyaImages/HotCappucino.jpg",
      "description": "Espresso, steamed milk and\ncaramel syrup",
      "price": "2.75 JOD",
    },
    {
      "name": "Iced Cappucino",
      "image": "assets/kohiyaImages/IcedCappucino.jpg",
      "description": "Espresso, steamed milk and\ncaramel syrup",
      "price": "3.00 JOD",
    },
    {
      "name": "Mocha",
      "image": "assets/kohiyaImages/Mocha.jpg",
      "description": "Espresso with chocolate syrup\nand steamed milk",
      "price": "4.50 JOD"
    },
    {
      "name": "Matcha Latte",
      "image": "assets/kohiyaImages/MatchaLatte.jpg",
      "description": "Green tea powder with steamed milk\nserved hot or cold",
      "price": "4.75 JOD"
    },
    {
      "name": "Caramel Macchiato",
      "image": "assets/kohiyaImages/CaramelMacchiato.jpg",
      "description": "Espresso with steamed milk\nand caramel drizzle",
      "price": "4.50 JOD"
    },
    {
      "name": "Espresso Shot",
      "image": "assets/kohiyaImages/EspressoShot.jpg",
      "description": "Pure espresso served\nin a small cup",
      "price": "2.50 JOD"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8E3B6),

      // Bottom navigation bar
      bottomNavigationBar: Container(
        height: 87,
        decoration: BoxDecoration(color: Color(0xFF834D1E)),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,//  عشان ما تلزق فوق
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.coffee, color: Color(0xFFFCF2D9)),
                  ),
                  Text(
                    "Drink Menu",
                    style: TextStyle(color: Color(0xFFFCF2D9), fontSize: 10),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => My_Orders()),
                      );
                    },
                    icon: Icon(
                      Icons.list_alt_rounded,
                      color: Color(0xFFFCF2D9),
                    ),
                  ),
                  Text(
                    "My Orders",
                    style: TextStyle(color: Color(0xFFFCF2D9), fontSize: 10),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignInPage()),
                      );
                    },
                    icon: Icon(Icons.exit_to_app, color: Color(0xFFFCF2D9)),
                  ),
                  Text(
                    "Logout",
                    style: TextStyle(color: Color(0xFFFCF2D9), fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),


      body: Column(
        children: [
          // Best seller block
          Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Color(0xFF834D1E),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Color(0xFF834D1E), width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Best seller of the week",
                      style: TextStyle(color: Color(0xFFFCF2D9), fontSize: 12),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Iced Spanish Latte",
                      style: TextStyle(
                        color: Color(0xFFFCF2D9),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 45),
                    Row(
                      children: [
                        Text(
                          "More info",
                          style: TextStyle(
                            color: Color(0xFFFCF2D9),
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(width: 20),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DrinkDetailPage(drink: drinks[1]),
                              ),
                            );
                          },
                          icon: Icon(Icons.arrow_forward),
                          color: Color(0xFFFCF2D9),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  width: 120,
                  height: 122,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage('assets/kohiyaImages/Spanish.jpg'),
                      fit: BoxFit.cover,//عشان تخلي زوايا الصورة مدورة
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Drinks list
          Expanded(
            child: ListView.builder(
              itemCount: drinks.length,
              itemBuilder: (context, index) {
                final drink = drinks[index];
                return Center(
                  child: Container(
                    margin: EdgeInsets.all(10),
                    width: 345,
                    height: 129,
                    decoration: BoxDecoration(
                      color: Color(0xFFFCF2D9),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Color(0xFF834D1E), width: 1),
                    ),
                    padding: EdgeInsets.all(10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 75,
                          height: 91,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            image: DecorationImage(
                              image: AssetImage(drink["image"]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          DrinkDetailPage(drink: drink),
                                    ),
                                  );
                                },
                                child: Text(
                                  drink["name"],
                                  style: TextStyle(
                                    color: Color(0xFF834D1E),
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                drink["description"],
                                style: TextStyle(
                                  color: Color(0xFF834D1E),
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                drink["price"],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF834D1E),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

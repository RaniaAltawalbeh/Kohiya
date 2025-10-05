import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DrinkDetailPage extends StatefulWidget {
  final Map<String, dynamic> drink;

  const DrinkDetailPage({required this.drink});

  @override
  State<DrinkDetailPage> createState() => _DrinkDetailPageState();
}

class _DrinkDetailPageState extends State<DrinkDetailPage> {
  String s1 = "Small";
  bool cb = false;
  bool cb2 = false;
  int quantity = 1;
  List<String> size = ["Small", "Medium", "Large"];

  // Reference to Firestore collection
  final CollectionReference cart = FirebaseFirestore.instance.collection('cart');

  void _addToCart() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('You must be logged in to add to cart')),
      );
      return;
    }

    List<String> customizations = [];
    if (cb) customizations.add("Cream");
    if (cb2) customizations.add("Syrup");

    try {
      await cart.add({
        'userId': user.uid,
        'name': widget.drink['name'],
        'description': widget.drink['description'],
        'price': widget.drink['price'],
        'size': s1,
        'customizations': customizations,
        'quantity': quantity,
        'image': widget.drink['image'],
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Drink added to your cart!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add to cart: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF8E3B6),
        title:
        Text(
            "Detail",
            style: TextStyle(
              color: Color(0xFF834D1E),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Color(0xFFF8E3B6),
      body: Padding(
        padding: const EdgeInsets.all(33.0),
        child: Column(
          children: [
            Container(
              width: 365,
              height: 236,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                image: DecorationImage(
                  image: AssetImage(widget.drink["image"]),//عشان الصفحة الماضية Stateless
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  widget.drink["name"],
                  style: TextStyle(
                    fontSize: 24,
                    color: Color(0xFF834D1E),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  widget.drink["description"],
                  style: TextStyle(fontSize: 18, color: Color(0xFF834D1E)),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  "Size",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF834D1E),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                for (int i = 0; i < size.length; i++)
                  Row(
                    children: [
                      Radio(
                        value: size[i],
                        groupValue: s1,
                        onChanged: (value) {
                          setState(() {
                            s1 = value!;
                          });
                        },
                      ),
                      Text(
                        size[i],
                        style: TextStyle(
                          color: Color(0xFF57280A),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  "Customization",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF834D1E),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Checkbox(
                  value: cb,
                  onChanged: (b) {
                    setState(() {
                      cb = b!;
                    });
                  },
                ),
                Text(
                  "Add cream",
                  style: TextStyle(
                    color: Color(0xFF57280A),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 10),
                Checkbox(
                  value: cb2,
                  onChanged: (b) {
                    setState(() {
                      cb2 = b!;
                    });
                  },
                ),
                Text(
                  "Add syrup",
                  style: TextStyle(
                    color: Color(0xFF57280A),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Text(
                  widget.drink["price"],
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF57280A),
                  ),
                ),
                SizedBox(width: 200),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFF834D1E),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove, color: Colors.white),
                        onPressed: () {
                          setState(() {
                            if (quantity > 1) quantity--;
                          });
                        },
                      ),
                      Text(
                        "$quantity",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.add, color: Colors.white),
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 3),
            SizedBox(
              width: 377,
              height: 48,
              child: ElevatedButton(
                onPressed: _addToCart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF834D1E),
                  foregroundColor: Color(0xFFFCF2D9),//لون الtext
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text("Add to cart"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

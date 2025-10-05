import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:kohiya/MainPage.dart';
import 'SignIn.dart';

class My_Orders extends StatefulWidget {
  const My_Orders({super.key});

  @override
  State<My_Orders> createState() => _My_OrdersState();
}

class _My_OrdersState extends State<My_Orders> {
  final CollectionReference cart = FirebaseFirestore.instance.collection('cart');
  final user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: Text("My Orders"),centerTitle: true,),
        body: Center(child: Text("You must log in to see your orders.")),
      );
    }

    return Scaffold(

      bottomNavigationBar: Container(
        height: 87,
        decoration: BoxDecoration(color: Color(0xFF834D1E)),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MainPage()),
                      );
                    },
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
                    onPressed: () {},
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
      appBar: AppBar(
        backgroundColor: Color(0xFFF8E3B6),
        title: Center(
          child: Text(
            "My Orders",
            style: TextStyle(
              color: Color(0xFF834D1E),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      backgroundColor: Color(0xFFF8E3B6),
      body: StreamBuilder<QuerySnapshot>(
        stream: cart.where('userId', isEqualTo: user!.uid).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());//لما يعمل loading بطلع دائرة
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                "No orders yet",
                style: TextStyle(
                  color: Color(0xFF834D1E),
                  fontSize: 18,
                ),
              ),
            );
          }

          var orders = snapshot.data!.docs;

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              var order = orders[index].data() as Map<String, dynamic>;

              bool addCream = order['customizations']?.contains("Cream") ?? false;//لو كانت null بترجع false عشان ما تخرب الدنيا
              bool addSyrup = order['customizations']?.contains("Syrup") ?? false;

              return Center(
                child: Container(
                  margin: EdgeInsets.all(10),
                  width: 345,
                  height: 129,
                  decoration: BoxDecoration(
                    color: Color(0xFFFCF2D9),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Color(0xFF834D1E),
                      width: 1,
                    ),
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
                            image: AssetImage(order["image"]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order["name"],
                              style: TextStyle(
                                color: Color(0xFF834D1E),
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              order["price"],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF834D1E),
                              ),
                            ),
                            SizedBox(height: 2),
                            Text("Quantity: ${order["quantity"]}",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF834D1E),
                                )),
                            Text("Size: ${order['size']}",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF834D1E),
                                )),
                            if (addCream) Text("With cream",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF834D1E),
                                )),
                            if (addSyrup) Text("With syrup",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF834D1E),
                                )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:kohiya/My_Orders.dart';
import 'package:provider/provider.dart';
import 'auth_provider.dart';
import 'SignUpPage.dart';
import 'MainPage.dart';
import 'SignIn.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


Future <void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ChangeNotifierProvider(
    create: (context) => AuthProvider(),
    child: MyApp(),
  ),);
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      initialRoute: '/',
      routes: {
        '/': (context) => SignInPage(),
        '/signup': (context) => SignUpPage(),
        '/Add': (context) => MainPage(),
        '/view': (context) => My_Orders(),
      },

      title: "Kohiya",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),

    );
  }
}

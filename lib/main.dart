import 'package:basicapp/signup_screen.dart';
import 'package:basicapp/splash_screen.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'menu_screen.dart';


void main() {
  runApp(FoodZoneApp());
}

class FoodZoneApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lattofatto',
      theme: ThemeData(
        fontFamily: 'Poppins',
        primarySwatch: Colors.red,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignUpScreen(),
        '/menu': (context) => MenuScreen(),
      },
    );
  }
}

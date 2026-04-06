import 'package:flutter/material.dart';
import 'package:untitled/screens/login/login_screen.dart';

import 'screens/home/home_screen.dart';

void main() {

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'faceBook App',
     debugShowCheckedModeBanner: false,
      routes: {
        LoginScreen.routeName:(context)=>LoginScreen(),
        HomeScreen .routeName:(context)=>HomeScreen(),

      },
      initialRoute: LoginScreen.routeName,
    );
  }
}



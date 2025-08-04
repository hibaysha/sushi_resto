import 'package:flutter/material.dart';
import 'package:sushi_resto/pages/homepage.dart';
import 'package:sushi_resto/pages/menu_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Homepage(),
      routes: {
        '/homepage': (context) => Homepage(),
        '/menupage': (context) => MenuPage(),
      },
    );
  }
}

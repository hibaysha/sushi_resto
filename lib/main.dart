import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sushi_resto/molels/shop.dart';
import 'package:sushi_resto/pages/cart_pages.dart';
import 'package:sushi_resto/pages/homepage.dart';
import 'package:sushi_resto/pages/menu_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => Shop(), child: const MyApp()),
  );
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
        '/cartpage': (context) => CartPage(),
      },
    );
  }
}

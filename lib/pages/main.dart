import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoesphere_app/pages/cart_provider.dart';
import 'package:shoesphere_app/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        title: 'Shoe Collection',
        home: HomePage()
      ),
    );
  }
}


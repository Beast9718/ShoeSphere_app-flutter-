import 'package:flutter/material.dart';
import 'package:shoesphere_app/pages/cart.dart';
import 'package:shoesphere_app/pages/product_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
 int current_page=0;
 List<Widget> pages=[ProductList(),Cart()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: current_page==0?ProductList():Cart(),
      body: IndexedStack(index: current_page,
      children: pages,),
      bottomNavigationBar: BottomNavigationBar(
        iconSize: 30,
        selectedFontSize: 0,
        unselectedFontSize: 0,
        currentIndex: current_page,
        onTap: (value){
          setState(() {
            current_page=value;
          },);
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ''),
        ],
        selectedItemColor: Colors.black,
      ),
    );
  }
}

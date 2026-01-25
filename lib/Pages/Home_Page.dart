import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fooddelivery/Pages/Items_Page.dart';

import '../Widgets/Grid_View_Item.dart';
import '../Models/product_item.dart';
import 'Account_Page.dart';
import 'Favorites_Page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override|
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  List<Widget> pages = [ItemsPage(), FavoritePage(), AccountPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black54,
        onTap: (index) {
          setState(() {
            this.index = index;
          });
        },
        currentIndex: index,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "favorite",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_box),
            label: "account",
          ),
        ],
      ),

      backgroundColor: Color(0xFFECECEC),

      appBar: AppBar(
        title: Text(
          "Home Page",
          style: Theme.of(
            context,
          ).textTheme.displayLarge!.copyWith(color: Colors.white70),
        ),
        centerTitle: true,
      ),
      body: pages.elementAt(index),
    );
  }
}

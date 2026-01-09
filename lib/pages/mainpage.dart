import 'package:blinkitui/pages/categories.dart';
import 'package:blinkitui/pages/homepage.dart';
import 'package:blinkitui/pages/orderagain.dart';
import 'package:blinkitui/pages/printpage.dart';
import 'package:blinkitui/widgets/navbar.dart';
import 'package:flutter/material.dart';

class Mainpage extends StatefulWidget {
  const Mainpage({super.key});

  @override
  State<Mainpage> createState() => _MainpageState();
}

int currentIndex = 0;

final List<Widget> pages = [
  Homepage(),
  Orderagain(),
  Categories(),
  Printpage(),
];

class _MainpageState extends State<Mainpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),
      bottomNavigationBar: Navbar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}

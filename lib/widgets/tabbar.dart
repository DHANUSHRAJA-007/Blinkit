import 'package:flutter/material.dart';

class Tabbar extends StatelessWidget {
  const Tabbar({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return TabBar(
      isScrollable: true,
      indicatorColor: Colors.white,
      labelColor: Colors.white,
      unselectedLabelColor: Colors.grey,

      tabs: [
        Tab(
          icon: Icon(
            Icons.shopping_bag,
            size: width * 0.05, // 20
            color: Colors.white,
          ),
          text: "All",
        ),
        Tab(
          icon: Icon(
            Icons.headphones,
            size: width * 0.05, // 20
            color: Colors.white,
          ),
          text: "Electronics",
        ),
        Tab(
          icon: Icon(
            Icons.spa,
            size: width * 0.05, // 20
            color: Colors.white,
          ),
          text: "Beauty",
        ),

        Tab(
          icon: Icon(Icons.light, size: width * 0.05, color: Colors.white),
          text: "Decor",
        ),
        Tab(
          icon: Icon(
            Icons.child_friendly,
            color: Colors.white,
            size: width * 0.05, // 20
          ),
          text: "Kids",
        ),
        Tab(
          icon: Icon(
            Icons.card_giftcard,
            color: Colors.white,
            size: width * 0.05, // 20
          ),
          text: "Gifting",
        ),
        Tab(
          icon: Icon(
            Icons.shopping_cart,
            color: Colors.white,
            size: width * 0.05, // 20
          ),
          text: "Imported",
        ),
      ],
    );
  }
}

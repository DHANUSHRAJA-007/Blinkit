import 'package:blinkitui/pages/allpage.dart';
import 'package:blinkitui/pages/beauty.dart';
import 'package:blinkitui/pages/categories.dart';
import 'package:blinkitui/pages/decor.dart';
import 'package:blinkitui/pages/mainpage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'cart_provider.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (_) => CartProvider(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Decor(),
      title: "Blinkit.in",
    );
  }
}

import 'package:blinkitui/pages/allpage.dart';
import 'package:blinkitui/pages/beauty.dart';
import 'package:blinkitui/pages/decor.dart';
import 'package:blinkitui/pages/electronics.dart';
import 'package:blinkitui/pages/gifting.dart';
import 'package:blinkitui/pages/imported.dart';
import 'package:blinkitui/pages/kids.dart';
import 'package:blinkitui/widgets/findbar.dart';
import 'package:blinkitui/widgets/tabbar.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 7,
      child: Scaffold(
        body: Column(
          children: [
            // 🔹 HEADER (NO SCROLL)
            Container(
              height: height * 0.31,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("effect2.png"),
                  fit: BoxFit.fill,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: height * 0.01,
                    left: width * 0.02,
                    child: Text(
                      "Blinkit in",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    left: width * 0.01,
                    top: height * 0.03,
                    child: Text(
                      "10 minutes",
                      style: TextStyle(
                        fontSize: width * 0.083, // 30
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    left: width * 0.02,
                    top: height * 0.095,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {},
                          child: Text(
                            "Erode , Tamilnadu",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {},
                          child: Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                            size: width * 0.055,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: height * 0.14, // 100
                    left: width * 0.05,
                    child: Findbar(),
                  ),
                  Positioned(
                    top: height * 0.05,
                    right: width * 0.18,
                    child: InkWell(
                      onTap: () {},
                      child: CircleAvatar(
                        backgroundColor: const Color.fromARGB(134, 13, 7, 7),
                        foregroundImage: NetworkImage(
                          'data:image/jpeg;base64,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',
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: height * 0.05,
                    right: width * 0.06,
                    child: InkWell(
                      onTap: () {},
                      child: CircleAvatar(
                        backgroundColor: const Color.fromARGB(
                          135,
                          158,
                          158,
                          158,
                        ),
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: height * 0.005,
                    right: width * 0.01,

                    child: SizedBox(
                      height: height * 0.0875,
                      width: width * 1,
                      child: Tabbar(),
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 TAB BAR (FIXED)
            // SizedBox(height: 70, child: Tabbar()),

            // 🔹 TAB PAGES (SCROLLABLE)
            Expanded(
              child: TabBarView(
                children: [
                  Allpage(),
                  Electronics(),
                  Beauty(),
                  Decor(),
                  Kids(),
                  Gifting(),
                  Imported(),
                ],
              ),
            ),
          ],
        ),

        // 🔹 BOTTOM NAV
      ),
    );
  }
}

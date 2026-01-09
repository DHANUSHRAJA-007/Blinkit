import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  const Navbar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.black,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
      unselectedLabelStyle: TextStyle(fontWeight: FontWeight.normal),
      currentIndex: currentIndex,
      onTap: onTap,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_outlined),
          label: "Order Again",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.category_outlined),
          label: "Category",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.print_outlined),
          label: "Print",
        ),
        BottomNavigationBarItem(
          icon: InkWell(
            onTap: () {
              showModalBottomSheet(
                isDismissible: true,
                context: context,
                isScrollControlled: true,
                builder: (context) {
                  return Stack(
                    children: [
                      Container(
                        height: 500,
                        width: 500,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(
                              "data:image/jpeg;base64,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",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 30,
                        left: 20,
                        child: Container(
                          height: 170,
                          width: 300,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 50,
                        left: 140,
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(
                                "data:image/png;base64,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",
                              ),
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 110,
                        left: 50,
                        child: Text(
                          "Your go-to food delivery app",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 150,
                        left: 70,
                        child: InkWell(
                          onTap: () {
                            
                          },
                          child: Container(
                            height: 40,
                            width: 200,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                            ),
                            child: Center(
                              child: Text(
                                "Install now",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
            child: Container(
              height: 30,
              width: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                image: DecorationImage(
                  image: NetworkImage(
                    "data:image/png;base64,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",
                  ),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
          label: "",
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

class Featuered extends StatelessWidget {
  final String image;
  final String text1;
  final String text2;
  const Featuered({
    super.key,
    required this.image,
    required this.text1,
    required this.text2,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        height: 114,
        width: 100,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          border: Border.all(
            width: 3,
            color: const Color.fromARGB(255, 43, 107, 218),
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(2.0),
            child: Container(
              height: 112,
              width: 90,
              decoration: BoxDecoration(
                color: Colors.brown,
                image: DecorationImage(
                  image: NetworkImage(image),
                  fit: BoxFit.fill,
                ),
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 17,
                    child: Container(
                      height: 18,
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(5),
                          bottomRight: Radius.circular(5),
                        ),
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Text(
                          "Featured",
                          style: TextStyle(color: Colors.red, fontSize: 10),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 18,
                    left: 18,
                    child: Text(
                      text1,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 30,
                    left: 22,
                    child: Text(
                      text2,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

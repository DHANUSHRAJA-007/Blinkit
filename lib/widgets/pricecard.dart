// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';

// class Pricecard extends StatelessWidget {
//   final String image;
//   final String name;
//   final String weight;
//   final String what;
//   final String price;
//   const Pricecard({
//     super.key,
//     required this.image,
//     required this.name,
//     required this.weight,
//     required this.price,
//     required this.what,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return  SizedBox(
//         height: 290,
//         width: 150,
//         child: Stack(
//           children: [
//             Positioned(
//               top: 15,
//               left: 10,
//               child: Container(
//                 height: 120,
//                 width: 125,
//                 decoration: BoxDecoration(
//                   image: DecorationImage(image: NetworkImage(image)),
//                   borderRadius: BorderRadius.all(Radius.circular(20)),
//                 ),
//               ),
//             ),
//             Positioned(
//               left: 125,
//               child: InkWell(onTap: () {}, child: Icon(Icons.favorite_outline)),
//             ),
//             Positioned(
//               top: 105,
//               left: 85,
//               child: Container(
//                 height: 40,
//                 width: 60,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   border: Border.all(
//                     color: const Color.fromARGB(179, 20, 85, 23),
//                   ),
//                   borderRadius: BorderRadius.all(Radius.circular(10)),
//                 ),
//                 child: Center(
//                   child: Text(
//                     what,
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: const Color.fromARGB(179, 20, 85, 23),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             Positioned(
//               top: 150,
//               left: 10,
//               child: Row(
//                 spacing: 2,
//                 children: [
//                   Container(
//                     height: 15,
//                     width: 15,
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromARGB(179, 20, 85, 23),
//                       ),
//                       borderRadius: BorderRadius.all(Radius.circular(3)),
//                     ),
//                     child: Center(
//                       child: CircleAvatar(
//                         radius: 4,
//                         backgroundColor: const Color.fromARGB(179, 20, 85, 23),
//                       ),
//                     ),
//                   ),
//                   Container(
//                     height: 15,
//                     width: 40,
//                     decoration: BoxDecoration(
//                       color: const Color.fromARGB(182, 255, 255, 255),

//                       borderRadius: BorderRadius.all(Radius.circular(2)),
//                     ),
//                     child: Center(
//                       child: Text(
//                         weight,
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                           fontSize: 10,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Positioned(
//               top: 170,
//               left: 10,
//               child: SizedBox(
//                 height: 120,
//                 width: 125,
//                 child: RichText(
//                   text: TextSpan(
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
//                     text: name,
//                   ),
//                 ),
//               ),
//             ),
//             Positioned(
//               left: 10,
//               top: 205,
//               child: Row(
//                 children: [
//                   InkWell(
//                     onTap: () {},
//                     child: Icon(
//                       Icons.star_outlined,
//                       size: 15,
//                       color: const Color.fromARGB(255, 255, 221, 0),
//                     ),
//                   ),
//                   InkWell(
//                     onTap: () {},
//                     child: Icon(
//                       Icons.star_outlined,
//                       size: 15,
//                       color: const Color.fromARGB(255, 255, 221, 0),
//                     ),
//                   ),
//                   InkWell(
//                     onTap: () {},
//                     child: Icon(
//                       Icons.star_outlined,
//                       size: 15,
//                       color: const Color.fromARGB(255, 255, 221, 0),
//                     ),
//                   ),
//                   InkWell(
//                     onTap: () {},
//                     child: Icon(
//                       Icons.star_outlined,
//                       size: 15,
//                       color: const Color.fromARGB(255, 255, 221, 0),
//                     ),
//                   ),
//                   InkWell(
//                     onTap: () {},
//                     child: Icon(
//                       Icons.star_half_outlined,
//                       size: 15,
//                       color: const Color.fromARGB(255, 255, 221, 0),
//                     ),
//                   ),
//                   Text(
//                     "(4,032)",
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                       fontSize: 10,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Positioned(
//               left: 10,
//               top: 226,
//               child: Row(
//                 spacing: 2,
//                 children: [
//                   Icon(
//                     CupertinoIcons.clock,
//                     size: 15,
//                     color: const Color.fromARGB(179, 20, 85, 23),
//                   ),
//                   Text(
//                     "9 MINS",
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                       fontSize: 10,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Positioned(
//               left: 10,
//               top: 241,
//               child: Row(
//                 children: [
//                   Text(
//                     "₹",
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                       fontSize: 15,
//                     ),
//                   ),
//                   Text(
//                     price,
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                       fontSize: 15,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Positioned(
//               top: 265,
//               left: 10,
//               child: Container(
//                 height: 20,
//                 width: 120,
//                 decoration: BoxDecoration(
//                   color: const Color.fromARGB(255, 177, 205, 175),
//                   borderRadius: BorderRadius.all(Radius.circular(5)),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 4.0),
//                   child: Row(
//                     spacing: 5,
//                     children: [
//                       Text(
//                         "See more like this",
//                         style: TextStyle(
//                           fontSize: 10,
//                           fontWeight: FontWeight.bold,
//                           color: const Color.fromARGB(179, 20, 85, 23),
//                         ),
//                       ),
//                       Container(height: 20, width: 2, color: Colors.grey),
//                       Icon(
//                         Icons.arrow_right,
//                         color: const Color.fromARGB(179, 20, 85, 23),
//                         size: 20,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );

//   }
// }
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Pricecard extends StatelessWidget {
  final String image;
  final String name;
  final String weight;
  final String what;
  final String price;

  const Pricecard({
    super.key,
    required this.image,
    required this.name,
    required this.weight,
    required this.price,
    required this.what,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SizedBox(
      height: height * 0.4, // 290 / 800
      width: width * 0.32,
      // 150 / 360
      child: Stack(
        children: [
          /// IMAGE
          Positioned(
            top: height * 0.035, // 15
            left: width * 0.02, // 10
            child: Container(
              height: height * 0.15, // 120
              width: width * 0.28, // 125
              decoration: BoxDecoration(
                image: DecorationImage(image: NetworkImage(image)),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          /// FAVORITE ICON
          Positioned(
            left: width * 0.25, // 125
            child: Icon(Icons.favorite_outline, size: width * 0.0556),
          ),

          /// WHAT BUTTON
          Positioned(
            top: height * 0.16, // 105
            left: width * 0.16, // 85
            child: Container(
              height: height * 0.05, // 40
              width: width * 0.13, // 60
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: const Color.fromARGB(179, 20, 85, 23),
                ),
                borderRadius: BorderRadius.circular(width * 0.0278),
              ),
              child: Center(
                child: Text(
                  what,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.0333,
                    color: const Color.fromARGB(179, 20, 85, 23),
                  ),
                ),
              ),
            ),
          ),

          /// WEIGHT
          Positioned(
            top: height * 0.2, // 150
            left: width * 0.02,
            child: Row(
              children: [
                Container(
                  height: height * 0.01875, // 15
                  width: height * 0.01875,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color.fromARGB(179, 20, 85, 23),
                    ),
                    borderRadius: BorderRadius.circular(width * 0.0083),
                  ),
                  child: Center(
                    child: CircleAvatar(
                      radius: width * 0.01,
                      backgroundColor: const Color.fromARGB(179, 20, 85, 23),
                    ),
                  ),
                ),
                SizedBox(width: width * 0.0001),
                Container(
                  height: height * 0.03,
                  width: width * 0.1111, // 40
                  alignment: Alignment.center,
                  child: Text(
                    weight,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.0278,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// NAME
          Positioned(
            top: height * 0.229, // 170
            left: width * 0.02,
            child: SizedBox(
              height: height * 0.15,
              width: width * 0.3472,
              child: Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: width * 0.031, // 15
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),

          /// STARS
          Positioned(
            top: height * 0.26, // 205
            left: width * 0.02,
            child: Row(
              children: [
                for (int i = 0; i < 4; i++)
                  Icon(
                    Icons.star_outlined,
                    size: width * 0.0317,
                    color: const Color.fromARGB(255, 255, 221, 0),
                  ),
                Icon(
                  Icons.star_half_outlined,
                  size: width * 0.0317,
                  color: const Color.fromARGB(255, 255, 221, 0),
                ),
                SizedBox(width: width * 0.011),
                Text(
                  "(4,032)",
                  style: TextStyle(
                    fontSize: width * 0.0278,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          /// DELIVERY TIME
          Positioned(
            top: height * 0.285, // 226
            left: width * 0.02,
            child: Row(
              children: [
                Icon(
                  CupertinoIcons.clock,
                  size: width * 0.0317,
                  color: const Color.fromARGB(179, 20, 85, 23),
                ),
                SizedBox(width: width * 0.011),
                Text(
                  "9 MINS",
                  style: TextStyle(
                    fontSize: width * 0.0278,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          /// PRICE
          Positioned(
            top: height * 0.31, // 241
            left: width * 0.0278,
            child: Row(
              children: [
                Text(
                  "₹",
                  style: TextStyle(
                    fontSize: width * 0.0417,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: width * 0.0417,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          /// SEE MORE
          Positioned(
            top: height * 0.355, // 265
            left: width * 0.014,
            child: Container(
              height: height * 0.032, // 20
              width: width * 0.301, // 120
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 177, 205, 175),
                borderRadius: BorderRadius.circular(width * 0.01),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: width * 0.002),
                  Text(
                    "See more like this",
                    style: TextStyle(
                      fontSize: width * 0.0278,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(179, 20, 85, 23),
                    ),
                  ),
                  SizedBox(width: width * 0.001),
                  Container(
                    height: height * 0.025,
                    width: width * 0.0056,
                    color: Colors.grey,
                  ),
                  Icon(
                    Icons.arrow_right,
                    size: width * 0.05,
                    color: const Color.fromARGB(179, 20, 85, 23),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

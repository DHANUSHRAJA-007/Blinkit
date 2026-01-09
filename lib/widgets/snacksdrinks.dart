// import 'package:flutter/material.dart';

// class Snacksdrinks extends StatelessWidget {
//   final String photo1;
//   final String photo2;
//   final String photo3;
//   final String photo4;
//   final String name1;
//   final String name2;
//   final String name3;
//   final String name4;
//   final String name5;
//   final String name6;
//   final String name7;
//   final String name8;
//   const Snacksdrinks({
//   super.key,
//   required this.photo1,
//   required this.photo2,
//   required this.photo3,
//   required this.photo4,
//   required this.name1,
//   required this.name2,
//   required this.name3,
//   required this.name4,
//   required this.name5,
//   required this.name6,
//   required this.name7,
//   required this.name8,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(10.0),
//           child: Row(
//             spacing: 25,
//             children: [
//               Column(
//                 spacing: 5,
//                 children: [
//                   InkWell(
//                     onTap: () {},
//                     child: Container(
//                       height: 100,
//                       width: 90,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           image: NetworkImage(photo1),
//                           fit: BoxFit.fill,
//                         ),
//                         borderRadius: BorderRadius.all(Radius.circular(10)),
//                       ),
//                     ),
//                   ),
//                   Column(
//                     children: [
//                       Text(
//                         name1,
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         name2,
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               Column(
//                 spacing: 5,
//                 children: [
//                   InkWell(
//                     onTap: () {},
//                     child: Container(
//                       height: 100,
//                       width: 90,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           image: NetworkImage(photo2),
//                           fit: BoxFit.fill,
//                         ),
//                         borderRadius: BorderRadius.all(Radius.circular(10)),
//                       ),
//                     ),
//                   ),
//                   Column(
//                     children: [
//                       Text(
//                         name3,
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         name4,
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               Column(
//                 spacing: 5,
//                 children: [
//                   InkWell(
//                     onTap: () {},
//                     child: Container(
//                       height: 100,
//                       width: 90,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           image: NetworkImage(photo3),
//                           fit: BoxFit.fill,
//                         ),
//                         borderRadius: BorderRadius.all(Radius.circular(10)),
//                       ),
//                     ),
//                   ),
//                   Column(
//                     children: [
//                       Text(
//                         name5,
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         name6,
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               Column(
//                 spacing: 5,
//                 children: [
//                   InkWell(
//                     onTap: () {},
//                     child: Container(
//                       height: 100,
//                       width: 90,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           image: NetworkImage(photo4),
//                           fit: BoxFit.fill,
//                         ),
//                         borderRadius: BorderRadius.all(Radius.circular(10)),
//                       ),
//                     ),
//                   ),
//                   Column(
//                     children: [
//                       Text(
//                         name7,
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         name8,
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';

class Snacksdrinks extends StatelessWidget {
  final String photo1;
  final String photo2;
  final String photo3;
  final String photo4;
  final String name1;
  final String name2;
  final String name3;
  final String name4;
  final String name5;
  final String name6;
  final String name7;
  final String name8;

  const Snacksdrinks({
    super.key,
    required this.photo1,
    required this.photo2,
    required this.photo3,
    required this.photo4,
    required this.name1,
    required this.name2,
    required this.name3,
    required this.name4,
    required this.name5,
    required this.name6,
    required this.name7,
    required this.name8,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// ITEM 1
        _item(photo1, name1, name2, height, width),

        /// ITEM 2
        _item(photo2, name3, name4, height, width),

        /// ITEM 3
        _item(photo3, name5, name6, height, width),

        /// ITEM 4
        _item(photo4, name7, name8, height, width),
      ],
    );
  }

  /// REUSABLE ITEM WIDGET
  Widget _item(
    String photo,
    String line1,
    String line2,
    double height,
    double width,
  ) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          InkWell(
            onTap: () {},
            child: Container(
              height: height * 0.1, // 100 / 800
              width: width * 0.16, // 90 / 360
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(photo),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(10), // 10
              ),
            ),
          ),
          SizedBox(height: height * 0.00625), // 5
          Text(
            line1,
            style: TextStyle(
              fontSize: width * 0.03, // 13
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            line2,
            style: TextStyle(
              fontSize: width * 0.03,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

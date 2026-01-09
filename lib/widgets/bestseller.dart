// import 'package:flutter/material.dart';

// class Bestseller extends StatelessWidget {
//   final String image1;
//   final String image2;
//   final String image3;
//   final String image4;
//   final String detail1;
//   final String detail2;
//   const Bestseller({
//     super.key,
//     required this.image1,
//     required this.image2,
//     required this.image3,
//     required this.image4,
//     required this.detail1,
//     required this.detail2,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(10.0),
//       child: Container(
//         height: 200,
//         width: 130,
//         decoration: BoxDecoration(
//           color: const Color.fromARGB(163, 189, 197, 201),
//           borderRadius: BorderRadius.all(Radius.circular(20)),
//         ),
//         child: InkWell(
//           borderRadius: BorderRadius.all(Radius.circular(20)),
//           onTap: () {},
//           child: Stack(
//             children: [
//               Positioned(
//                 top: 10,
//                 left: 8,
//                 child: Container(
//                   height: 50,
//                   width: 50,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: NetworkImage(image1),
//                       fit: BoxFit.fill,
//                     ),
//                     borderRadius: BorderRadius.all(Radius.circular(10)),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 10,
//                 left: 70,
//                 child: Container(
//                   height: 50,
//                   width: 50,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: NetworkImage(image2),
//                       fit: BoxFit.fill,
//                     ),
//                     borderRadius: BorderRadius.all(Radius.circular(10)),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 70,
//                 left: 8,
//                 child: Container(
//                   height: 50,
//                   width: 50,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: NetworkImage(image3),
//                       fit: BoxFit.fill,
//                     ),
//                     borderRadius: BorderRadius.all(Radius.circular(10)),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 70,
//                 left: 70,
//                 child: Container(
//                   height: 50,
//                   width: 50,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: NetworkImage(image4),
//                       fit: BoxFit.fill,
//                     ),
//                     borderRadius: BorderRadius.all(Radius.circular(10)),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 115,
//                 left: 35,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey),
//                     color: const Color.fromARGB(255, 236, 249, 255),
//                     borderRadius: BorderRadius.all(Radius.circular(10)),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(4.0),
//                     child: Text(detail1, style: TextStyle(fontSize: 10)),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 145,
//                 child: Padding(
//                   padding: EdgeInsets.all(10),
//                   child: RichText(
//                     text: TextSpan(
//                       text: detail2,
//                       style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class Bestseller extends StatelessWidget {
  final String image1;
  final String image2;
  final String image3;
  final String image4;
  final String detail1;
  final String detail2;

  const Bestseller({
    super.key,
    required this.image1,
    required this.image2,
    required this.image3,
    required this.image4,
    required this.detail1,
    required this.detail2,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.all(width * 0.025), // 10
      child: Container(
        height: height * 0.3, // 200 / 800
        width: width * 0.28, // 130 / 360
        decoration: BoxDecoration(
          color: const Color.fromARGB(163, 189, 197, 201),
          borderRadius: BorderRadius.circular(width * 0.0556), // 20
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(width * 0.0556),
          onTap: () {},
          child: Stack(
            children: [
              /// IMAGE 1
              Positioned(
                top: height * 0.02, // 10
                left: width * 0.03, // 8
                child: _imageBox(image1, height, width),
              ),

              /// IMAGE 2
              Positioned(
                top: height * 0.02,
                left: width * 0.15, // 70
                child: _imageBox(image2, height, width),
              ),

              /// IMAGE 3
              Positioned(
                top: height * 0.11, // 70
                left: width * 0.03,
                child: _imageBox(image3, height, width),
              ),

              /// IMAGE 4
              Positioned(
                top: height * 0.11,
                left: width * 0.15,
                child: _imageBox(image4, height, width),
              ),

              /// DETAIL TAG
              Positioned(
                top: height * 0.165, // 115
                left: width * 0.08, // 35
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    color: const Color.fromARGB(255, 236, 249, 255),
                    borderRadius: BorderRadius.circular(width * 0.0278), // 10
                  ),
                  padding: EdgeInsets.all(width * 0.0111), // 4
                  child: Text(
                    detail1,
                    style: TextStyle(
                      fontSize: width * 0.02, // 10
                    ),
                  ),
                ),
              ),

              /// TITLE
              Positioned(
                top: height * 0.21, // 145
                left: width * 0.0278,
                right: width * 0.0278,
                child: Text(
                  detail2,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: width * 0.0361, // 13
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// REUSABLE IMAGE BOX
  Widget _imageBox(String image, double height, double width) {
    return Container(
      height: height * 0.07, // 50
      width: height * 0.06,
      decoration: BoxDecoration(
        image: DecorationImage(image: NetworkImage(image), fit: BoxFit.cover),
        borderRadius: BorderRadius.circular(10), // 10
      ),
    );
  }
}

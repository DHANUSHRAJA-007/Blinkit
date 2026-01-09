// import 'package:flutter/material.dart';

// class Events extends StatelessWidget {
//   final String text;
//   final String image1;
//   final String image2;
//   const Events({
//     super.key,
//     required this.text,
//     required this.image1,
//     required this.image2,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       borderRadius: BorderRadius.all(Radius.circular(20)),
//       onTap: () {},
//       child: Container(
//         height: 150,
//         width: 230,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.all(Radius.circular(20)),
//           image: DecorationImage(image: NetworkImage(image1), fit: BoxFit.fill),
//         ),
//         child: Stack(
//           children: [
//             Positioned(
//               top: 15,
//               left: 18,
//               child: Text(
//                 text,
//                 style: TextStyle(
//                   fontSize: 15,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             Positioned(
//               top: 15,
//               left: 170,
//               child: Container(
//                 height: 40,
//                 width: 40,
//                 decoration: BoxDecoration(
//                   image: DecorationImage(
//                     image: NetworkImage(image2),
//                     fit: BoxFit.fill,
//                   ),
//                   borderRadius: BorderRadius.all(Radius.circular(5)),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class Events extends StatelessWidget {
  final String text;
  final String image1;
  final String image2;

  const Events({
    super.key,
    required this.text,
    required this.image1,
    required this.image2,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return InkWell(
      borderRadius: BorderRadius.circular(width * 0.0556), // 20
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: Container(
          height: height * 0.2, // 150
          width: width * 0.45, // 230
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width * 0.0556),
            image: DecorationImage(
              image: NetworkImage(image1),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              /// TEXT
              Positioned(
                top: height * 0.02, // 15
                left: width * 0.03, // 18
                child: SizedBox(
                  width: width * 0.3,
                  child: Text(
                    text,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: width * 0.0417, // 15
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              /// ICON IMAGE
              Positioned(
                top: height * 0.01875, // 15
                left: width * 0.32, // 170
                child: Container(
                  height: height * 0.05, // 40
                  width: height * 0.05,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(image2),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(width * 0.0139), // 5
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

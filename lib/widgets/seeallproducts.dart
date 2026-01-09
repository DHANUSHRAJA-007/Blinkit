// import 'package:flutter/material.dart';

// class Seeallproducts extends StatelessWidget {
//   const Seeallproducts({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 20.0, top: 15),
//       child: InkWell(
//         borderRadius: BorderRadius.all(Radius.circular(20)),
//         onTap: () {},
//         child: Container(
//           height: 50,
//           width: 450,
//           decoration: BoxDecoration(
//             color: const Color.fromARGB(163, 189, 197, 201),
//             borderRadius: BorderRadius.all(Radius.circular(20)),
//           ),
//           child: Stack(
//             children: [
//               Positioned(
//                 top: 8,
//                 left: 70,
//                 child: Container(
//                   height: 35,
//                   width: 35,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: NetworkImage(
//                         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjYllY9WrFxOoF-8WLFaBr94CjvtPKQB6kuw&s",
//                       ),
//                       fit: BoxFit.fill,
//                     ),
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 8,
//                 left: 86,
//                 child: Container(
//                   height: 35,
//                   width: 35,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: NetworkImage(
//                         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmCY1wSpLryUxZ1mUv8qcq25VFp6Scq_6fzw&s",
//                       ),
//                       fit: BoxFit.fitWidth,
//                     ),
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 8,
//                 left: 102,
//                 child: Container(
//                   height: 35,
//                   width: 35,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: NetworkImage(
//                         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6TbP5CECKMjrtp7Uu9RhwcK94SFdo7-lyDw&s",
//                       ),
//                       fit: BoxFit.fitWidth,
//                     ),
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 14,
//                 left: 160,
//                 child: Text(
//                   "See all products",
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     color: const Color.fromARGB(255, 0, 105, 190),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 10,
//                 left: 270,
//                 child: Icon(Icons.arrow_right, color: Colors.blue, size: 30),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class Seeallproducts extends StatelessWidget {
  const Seeallproducts({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.all(
        // left: width * 0.0556, // 20
        8,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(width * 0.0556), // 20
        onTap: () {},
        child: Container(
          height: height * 0.0625, // 50
          width: width * 1.25, // 450 (intentionally wide, scroll-safe)
          decoration: BoxDecoration(
            color: const Color.fromARGB(163, 189, 197, 201),
            borderRadius: BorderRadius.circular(width * 0.0556),
          ),
          child: Stack(
            children: [
              /// IMAGE 1
              Positioned(
                top: height * 0.01, // 8
                left: width * 0.1944, // 70
                child: _circleImage(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTjYllY9WrFxOoF-8WLFaBr94CjvtPKQB6kuw&s",
                  height,
                ),
              ),

              /// IMAGE 2
              Positioned(
                top: height * 0.01,
                left: width * 0.2389, // 86
                child: _circleImage(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmCY1wSpLryUxZ1mUv8qcq25VFp6Scq_6fzw&s",
                  height,
                ),
              ),

              /// IMAGE 3
              Positioned(
                top: height * 0.01,
                left: width * 0.2833, // 102
                child: _circleImage(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6TbP5CECKMjrtp7Uu9RhwcK94SFdo7-lyDw&s",
                  height,
                ),
              ),

              /// TEXT
              Positioned(
                top: height * 0.01, // 14
                left: width * 0.41, // 160
                child: Text(
                  "See all products",
                  style: TextStyle(
                    fontSize: width * 0.0417, // 15
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 0, 105, 190),
                  ),
                ),
              ),

              /// ARROW
              Positioned(
                top: height * 0.0, // 10
                left: width * 0.70, // 270
                child: Icon(
                  Icons.arrow_right,
                  color: Colors.blue,
                  size: width * 0.0833, // 30
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// REUSABLE CIRCLE IMAGE
  Widget _circleImage(String url, double height) {
    return Container(
      height: height * 0.04375, // 35
      width: height * 0.04375,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
      ),
    );
  }
}

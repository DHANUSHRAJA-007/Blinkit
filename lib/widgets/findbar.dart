// import 'package:flutter/material.dart';

// class Findbar extends StatelessWidget {
//   const Findbar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 60,
//       width: 460,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.all(Radius.circular(10)),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           SizedBox(
//             width: 50,
//             child: Center(
//               child: InkWell(onTap: () {}, child: Icon(Icons.search)),
//             ),
//           ),
//           InkWell(
//             onTap: () {},
//             child: SizedBox(
//               width: 350,
//               child: Text(
//                 "Search Secret santa",
//                 style: TextStyle(fontSize: 20),
//               ),
//             ),
//           ),

//           Container(height: 40, width: 1, color: Colors.grey),
//           SizedBox(
//             width: 50,
//             child: Center(
//               child: InkWell(onTap: () {}, child: Icon(Icons.mic)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class Findbar extends StatelessWidget {
  const Findbar({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Container(
      height: height * 0.075, // 60
      width: width * 0.8, // instead of fixed 460
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(width * 0.028), // 10
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Search icon
          SizedBox(
            width: width * 0.12, // 50
            child: Center(
              child: InkWell(
                onTap: () {},
                child: Icon(Icons.search, size: width * 0.06),
              ),
            ),
          ),

          /// Text
          InkWell(
            onTap: () {},
            child: SizedBox(
              width: width * 0.55, // 350
              child: Text(
                "Search Secret santa",
                style: TextStyle(
                  fontSize: width * 0.055, // 20
                  color: Colors.black54,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),

          /// Divider
          Container(
            height: height * 0.05, // 40
            width: width * 0.003, // 1
            color: Colors.grey,
          ),

          /// Mic icon
          SizedBox(
            width: width * 0.12,
            child: Center(
              child: InkWell(
                onTap: () {},
                child: Icon(Icons.mic, size: width * 0.06),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

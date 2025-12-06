// import 'package:flutter/material.dart';
//
// import 'lawyer_sign_in_screen.dart';
//
// class SelectRoleScreen extends StatelessWidget {
//   const SelectRoleScreen({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: 393,
//         height: 852,
//         color: const Color(0xFF17375E),
//         child: Stack(
//           children: [
//             /// 🔹 TOP ILLUSTRATION IMAGE
//             Positioned(
//               left: -31,
//               top: 19,
//               width: 456,
//               height: 456,
//               child: Image.asset(
//                 "assets/images/illustration.png",
//                 fit: BoxFit.contain,
//               ),
//             ),
//
//             /// 🔹 LAWYER BUTTON CONTAINER
//             Positioned(
//               left: 15,
//               top: 434,
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => const LawyerSignIn()),
//                   );
//                 },
//                 child: Container(
//                   width: 177,
//                   height: 154,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFA2F9FF),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                 ),
//               ),
//             ),
//
//             /// 🔹 CLIENT BUTTON CONTAINER
//             Positioned(
//               left: 203,
//               top: 434,
//               child: GestureDetector(
//                 onTap: () {
//                   Navigator.pushNamed(context, "/clientSignin");
//                 },
//                 child: Container(
//                   width: 177,
//                   height: 154,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFD2EFF1),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                 ),
//               ),
//             ),
//
//
//             /// 🔹 LAWYER IMAGE
//             Positioned(
//               left: 66,
//               top: 453,
//               child: Image.asset(
//                 "assets/images/lawyer.png",
//                 width: 75,
//                 height: 75,
//                 fit: BoxFit.contain,
//               ),
//             ),
//
//
//             /// 🔹 CLIENT IMAGE
//             Positioned(
//               left: 254,
//               top: 455,
//               child: Image.asset(
//                 "assets/images/client.png",
//                 width: 75,
//                 height: 75,
//                 fit: BoxFit.contain,
//               ),
//             ),
//
//             /// 🔹 LAWYER TEXT
//             Positioned(
//               left: 47,
//               top: 538,
//               child: const Text(
//                 "LAWYER",
//                 style: TextStyle(
//                   fontSize: 26.28,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF17375E),
//                 ),
//               ),
//             ),
//
//             /// 🔹 CLIENT TEXT
//             Positioned(
//               left: 244,
//               top: 538,
//               child: const Text(
//                 "CLIENT",
//                 style: TextStyle(
//                   fontSize: 26.28,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF17375E),
//                 ),
//               ),
//             ),
//
//             /// 🔹 PLEASE SELECT ONE TEXT
//             const Positioned(
//               left: 84,
//               top: 639,
//               child: Text(
//                 "Please Select One",
//                 style: TextStyle(
//                   fontSize: 26.88,
//                   fontWeight: FontWeight.w700,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//
//             /// 🔹 BOTTOM BLUE LINE
//             Positioned(
//               left: 51,
//               top: 601,
//               child: Container(
//                 width: 109,
//                 height: 7,
//                 color: const Color(0xFFA2F9FF),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'client_sign_in.dart';
import 'lawyer_sign_in_screen.dart';
// import 'client_sign_in_screen.dart';

class SelectRoleScreen extends StatelessWidget {
  const SelectRoleScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 393,
        height: 852,
        color: const Color(0xFF17375E),
        child: Stack(
          children: [
            /// 🔹 TOP ILLUSTRATION IMAGE
            Positioned(
              left: -31,
              top: 19,
              width: 456,
              height: 456,
              child: Image.asset(
                "assets/images/illustration.png",
                fit: BoxFit.contain,
              ),
            ),

            /// 🔹 LAWYER BOX + IMAGE CLICKABLE
            Positioned(
              left: 15,
              top: 434,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LawyerSignIn()),
                  );
                },
                child: Stack(
                  children: [
                    // Box
                    Container(
                      width: 177,
                      height: 154,
                      decoration: BoxDecoration(
                        color: const Color(0xFFA2F9FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    // Image
                    Positioned(
                      left: 51, // original image position relative to the screen
                      top: 453 - 434, // adjust relative to box
                      child: Image.asset(
                        "assets/images/lawyer.png",
                        width: 75,
                        height: 75,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// 🔹 CLIENT BOX + IMAGE CLICKABLE
            Positioned(
              left: 203,
              top: 434,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ClientSignIn()),
                  );
                },
                child: Stack(
                  children: [
                    // Box
                    Container(
                      width: 177,
                      height: 154,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD2EFF1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    // Image
                    Positioned(
                      left: 51, // relative to box
                      top: 21, // original: 455 - 434 = 21
                      child: Image.asset(
                        "assets/images/client.png",
                        width: 75,
                        height: 75,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// 🔹 LAWYER TEXT
            Positioned(
              left: 47,
              top: 538,
              child: const Text(
                "LAWYER",
                style: TextStyle(
                  fontSize: 26.28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF17375E),
                ),
              ),
            ),

            /// 🔹 CLIENT TEXT
            Positioned(
              left: 244,
              top: 538,
              child: const Text(
                "CLIENT",
                style: TextStyle(
                  fontSize: 26.28,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF17375E),
                ),
              ),
            ),

            /// 🔹 PLEASE SELECT ONE TEXT
            const Positioned(
              left: 84,
              top: 639,
              child: Text(
                "Please Select One",
                style: TextStyle(
                  fontSize: 26.88,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),

            /// 🔹 BOTTOM BLUE LINE
            Positioned(
              left: 51,
              top: 601,
              child: Container(
                width: 109,
                height: 7,
                color: const Color(0xFFA2F9FF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

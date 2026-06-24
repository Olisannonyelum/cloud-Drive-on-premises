// import 'package:flutter/material.dart';

// class Animated_Opacity extends StatefulWidget {
//   const Animated_Opacity({super.key});

//   @override
//   State<Animated_Opacity> createState() => _Animated_OpacityState();
// }

// class _Animated_OpacityState extends State<Animated_Opacity> {
//   double value = 1;
//   double opacity = 0;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           return Center(
//             child: Column(
//               // crossAxisAlignment: CrossAxisAlignment.center,
//               // mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 SizedBox(
//                   height: constraints.maxHeight * 0.5,
//                   width: constraints.maxWidth * 0.7,
//                   child: AnimatedOpacity(
//                     opacity: opacity,
//                     duration: Duration(seconds: 2),
//                     child: Image(
//                       image: AssetImage(
//                         'asset/jonatan-pie-3l3RwQdHRHg-unsplash.jpg',
//                       ),
//                     ),
//                   ),
//                 ),
//                 // ignore: unnecessary_this
//                 Slider(
//                   label: '${this.value}',
//                   max: 100,
//                   min: 0,
//                   value: this.value,
//                   onChanged: (value) {
//                     setState(() {
//                       this.value = value;
//                       this.opacity = value / 100;
//                     });
//                   },
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// /**
//  Center(
//         child: FractionallySizedBox(
//           widthFactor: 0.8,
//           heightFactor: 0.8,
//           child: AnimatedOpacity(
//             opacity: 1,
//             duration: Duration(seconds: 10),
//             child: Image(
//               image: AssetImage('asset/jonatan-pie-3l3RwQdHRHg-unsplash.jpg'),
//             ),
//           ),
//         ),
//       ),
//  */

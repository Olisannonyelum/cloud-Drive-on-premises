// // Make sure to add following packages to pubspec.yaml:
// // * media_kit
// // * media_kit_video
// // * media_kit_libs_video
// import 'package:file_uploader/konstants/appConfig.dart';
// import 'package:flutter/material.dart';

// import 'package:media_kit/media_kit.dart';                      // Provides [Player], [Media], [Playlist] etc.
// import 'package:media_kit_video/media_kit_video.dart';          // Provides [VideoController] & [Video] etc.



// class videoWidet extends StatefulWidget {
//   const videoWidet({Key? key}) : super(key: key);
//   @override
//   State<videoWidet> createState() => MyScreenState();
// }

// class MyScreenState extends State<videoWidet> {
//   // Create a [Player] to control playback.
//   late final player = Player();
//   // Create a [VideoController] to handle video output from [Player].
//   late final controller = VideoController(player);

//   @override
//   void initState() {
//     super.initState();
//     // Play a [Media] or [Playlist].
//     player.open(Media('http://10.0.2.2:8000/openFile/2/?ext=mp4'));
//   }

//   @override
//   void dispose() {
//     player.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: SizedBox(
//         width: MediaQuery.of(context).size.width,
//         height: MediaQuery.of(context).size.width * 9.0 / 16.0,
//         // Use [Video] widget to display video output.
//         child: Video(controller: controller),
//       ),
//     );
//   }
// }
// import 'package:file_uploader/konstants/appConfig.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_vlc_player/flutter_vlc_player.dart';

// class VlcWidget extends StatefulWidget {
//   const VlcWidget({super.key});

//   @override
//   State<VlcWidget> createState() => _VlcWidgetState();
// }

// class _VlcWidgetState extends State<VlcWidget> {
//   late VlcPlayerController _videoPlayerController;

//   @override
//   void initState() {
//     super.initState();

//     _videoPlayerController = VlcPlayerController.network(
//       // 'https://media.w3.org/2010/05/sintel/trailer.mp4',
//       '${Appconfig.domainName}/openFile/1/?ext=mp4',
//       hwAcc: HwAcc.full,
//       autoPlay: false,
//       options: VlcPlayerOptions(),
//     );
//   }

//   @override
//   void dispose() async {
//     super.dispose();
//     await _videoPlayerController.stopRendererScanning();
//     await _videoPlayerController.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Center(
//         child: VlcPlayer(
//           controller: _videoPlayerController,
//           aspectRatio: 16 / 9,
//           placeholder: Center(child: CircularProgressIndicator()),
//         ),
//       ),
//     );
//   }
// }

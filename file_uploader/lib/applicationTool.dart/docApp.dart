import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:microsoft_viewer/microsoft_viewer.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:http/http.dart' as http;

class Docapp extends StatelessWidget {
  Docapp({super.key, required this.extensionType, required this.openFile});
  String extensionType;
  String openFile;

  Future<dynamic> get_doc() async {
    var response = await http.get(Uri.parse(openFile));
    return response;
  }

  @override
  Widget build(BuildContext context) {
    // final ext = url.split('.').last.toLowerCase();

    switch (extensionType) {
      case 'pdf':
        return SfPdfViewer.network(openFile);

      // case 'txt':
      // case 'json':
      // case 'xml':
      // case 'yaml':
      // case 'yml':
      // case 'csv':
      // case 'log':
      // case 'ini':
      // case 'cfg':
      // case 'conf':
      // case 'reg':
      // case 'md':
      // case 'html':
      // case 'htm':
      //   return

      case 'doc':
      case 'docx':
      case 'xls':
      case 'xlsx':
      case 'ppt':
      case 'pptx':
        return FutureBuilder(
          future: this.get_doc(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            }
            if (snapshot.connectionState == ConnectionState.done) {
              print('done..........');
              // print(snapshot.data.bodyBytes);
              
              if (snapshot.hasData) {
                return MicrosoftViewer(snapshot.data.bodyBytes, true);
              }
            }
            return Text('NO Data');
          },
        );

      default:
        return Text('Could Not handle extension Type');
    }
  }
}

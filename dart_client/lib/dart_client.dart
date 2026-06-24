import 'dart:io';
import 'dart:math';

import 'package:dio/dio.dart';

// int calculate() {
//   return 6 * 7;
// }

class FileHandler {
  static Future<void> Run_Upload({String? filePath}) async {
    Dio dio = Dio();
    // FILE
    File file = File(
      // 'C:/Users/hp/Documents/new work space/fileHandlingProject/__somefile/14b1fef3-f181-46c7-b0e1-d7db884a7025.jpg',
      filePath ?? 'assets/14b1fef3-f181-46c7-b0e1-d7db884a7025.jpg',
    );
    print(file.existsSync());
    if (file.existsSync()) {
      // extract name
      String name = file.path.split('/').last;
      print(name);
      FormData form = FormData.fromMap({
        'title': 'file to upload',
        'file': await MultipartFile.fromFile(
          file.path,
          filename: name,
          // contentType: DioMediaType.parse('application/png'),
        ),
      });

      try {
        await dio.post(
          'http://127.0.0.1:8000/upload/',
          data: form,
          onSendProgress: (count, total) => print('${(count * 100 / total).toInt()}%'),
        );
      } on DioException catch (e) {
        print(e.response);
      }
    }
    //
  }

  static Future<void> Download() async {
    Dio dio = Dio();
    // String filename = 'Downloade.png';
    Directory dir = Directory(
      'C:/Users/hp/Documents/new work space/fileHandlingProject/__somefile/download/',
    );
    print(dir.existsSync());
    print(Random().nextInt(100) + 1);

    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
      print('Directory created');
    }

    String fileName = '${dir.path}/download-${Random().nextInt(100) + 1}.png';
    try {
      await dio.download(
        'http://127.0.0.1:8000/download/12/',
        fileName,
        onReceiveProgress: (count, total) {
          print('Downloaded ${count * 100 / total}% of $total');
        },
      );
    } on DioException catch (e) {
      print(e.response);
    }
  }
}

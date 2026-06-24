// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';
import 'dart:collection';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:file_uploader/Custom_Class/DocType.dart';
import 'package:file_uploader/konstants/appConfig.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod/legacy.dart';

class UploadStateNotifier extends StateNotifier<AsyncValue<StateData>> {
  late StreamSubscription<void> _queueListenerSubscription;

  UploadStateNotifier() : super(AsyncValue.loading()) {
    state = AsyncValue.loading();
    _queueListenerSubscription = this.QueueListener().listen(
      (event) => print('Action mane'),
    );
  }

  @override
  void dispose() {
    _queueListenerSubscription.cancel();
    super.dispose();
  }

  //!>[!NOTE] this Queue is not in use
  Queue<File> totalFile_at_wait = Queue();
  Queue<QueueRequest> UploadQueue = Queue();

  //!......>[!TIP] This solve the problem of early clearing of file caches of the file picker....
  Future<List<File>> _copyFilesToPersistent(List<File> files) async {
    final appDir = await getTemporaryDirectory(); // More persistent than temp
    List<File> copiedFiles = [];
    // getApplicationDocumentsDirectory
    for (File file in files) {
      try {
        final fileName = file.path.split('/').last;
        final persistentFile = File('${appDir.path}/$fileName');
        await file.copy(persistentFile.path);
        copiedFiles.add(persistentFile);
      } catch (e) {
        print('Error copying file: $e');
      }
    }
    return copiedFiles;
  }
  //!.........................................................

  Future<void> Upload({
    String? parentFolder,
    required DocType mediaType,
    List<File>? files,
    String? dirPath,
  }) async {
    state = AsyncValue.loading();
    //todo: adding to the queue
    print('⬆️⬆️⬆️ QueueRequest Add');

    // Copy files immediately to persistent location
    List<File>? persistentFiles;
    if (files != null && files.isNotEmpty) {
      persistentFiles = await _copyFilesToPersistent(files);
    }

    UploadQueue.add(
      QueueRequest(
        fileParentFolder: parentFolder,
        mediaType: mediaType,
        dirPath: dirPath,
        files: persistentFiles,
        queueRequest_ID: Random().nextInt(20),
      ),
    );
  }

  Future<void> UploadFile({
    String? parentFolder,
    required List<File> files,
    required DocType docType,
    required int Upload_id,
  }) async {
    //>[!TODO] update the total file at wait (pending files)
    files.map((e) => totalFile_at_wait.add(e)).toList();
    //*>[!TODO] main uploading with dio package
    if (true) {
      Dio dio = Dio();
      FormData formData = FormData();
      //*>[!]
      formData.fields.add(MapEntry('folder', parentFolder ?? 'root'));
      for (File e in files) {
        formData.files.add(
          MapEntry(
            'files',
            await MultipartFile.fromFile(
              e.path,
              filename: e.path.split('/').last,
            ),
          ),
        );
      }

      try {
        await dio.post(
          '${Appconfig.domainName}/multiple-upload/',
          data: formData,
          // options: Options(contentType: 'multipart/form-data'),
          onSendProgress: (count, total) {
            state = AsyncValue.data(
              StateData(
                totalAwait: this.UploadQueue.length,
                uploadingProgress: (count * 100 / total).toInt(),
                queueCount: this.UploadQueue.length,
                docType: docType,
                uploadingFileCount: files.length,
                // currentUpload: files[current].path.split('/').last,
                countUP: count,
              ),
            );
          },
        );
        //>[!note] for every completed download we update the pending file via the "totalFile_at_wait"
        this.totalFile_at_wait.removeFirst();
      } on DioException catch (e) {
        print('❌❌❌ This is the error message for Dio${e}');
      }
    }
  }

  Future<void> UploadFolder({required String dirPath}) async {
    state = AsyncValue.loading();
    print('.....................');
    Directory dir = Directory(dirPath);
    List<File> files = [];
    List<Directory> subdir = [];
    //>[!todo] Retrieving dirPath detail
    await for (var file in dir.list()) {
      if (file.statSync().type == FileSystemEntityType.file) {
        files.add(File(file.path));
      } else if (file.statSync().type == FileSystemEntityType.directory) {
        subdir.add(Directory(file.path));
      }
    }
    //>[!TODO] update the total file at wait
    files.map((e) => totalFile_at_wait.add(e)).toList();
    if (true) {
      // // print('The parent directory is ${dir.parent.toString()}::: and the this to ${dir.path.split('/').last}');
      Dio dio = Dio();
      FormData formData = FormData();
      formData.fields.add(MapEntry('folder', dir.path.split('/').last));
      for (File file in files) {
        formData.files.add(
          MapEntry(
            'files',
            await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
              // headers: {'this':'one'}
            ),
          ),
        );
      }
      try {
        dio.post(
          '${Appconfig.domainName}/multiple-upload/',
          data: formData,
          onSendProgress: (count, total) {
            state = AsyncValue.data(
              StateData(
                totalAwait: this.UploadQueue.length,
                uploadingProgress: (count * 100 / total).toInt(),
                queueCount: UploadQueue.length,
                docType: DocType.folder,
                countUP: 1,
              ),
            );
          },
        );
      } on DioException catch (e) {
        print('❌❌❌ This is the error message for Dio${e}');
      }
    }
    // for (int current = 0; current < files.length; current++) {
    //   //[!TODO] remove from the total file at wait
    //   totalFile_at_wait.removeFirst();
    //   //>[!TODO] Simulate the upload
    //   for (int k = 0; k <= 100; k++) {
    //     // print('this is the current: ${current}');
    //     await Future.delayed(Duration(milliseconds: 200));
    //     state = AsyncValue.data(
    //       StateData(
    //         totalAwait: this.totalFile_at_wait.length,
    //         docType: DocType.folder,
    //         queueCount: this.UploadQueue.length,
    //         uploadingProgress: k,
    //         currentUpload: files[current].path.split('/').last,
    //         uploadingFileCount: files.length,
    //         subDirCount: subdir.length,
    //         countUP: current,
    //       ),
    //     );
    //   }
    //   print('✅✅✅✅✅✅✅');
    // }

    // var fs = await dir.listSync().map((e) => e.path).toList();
    // print(fs);
  }

  //Todo: ################| A QUEUE SYSTEM THAT HANDLE MULTIPLE UPLOAD REQUEST  | #########

  Stream<void> QueueListener() async* {
    while (true) {
      print('==== 🦻🦻🦻LISTENING =====');
      if (UploadQueue.isNotEmpty) {
        //>[!ATTENTION] Picking up a request form the queue Store
        final request = UploadQueue.removeFirst();
        print(
          'LOG[ 💯] PROCESSING QUEUE REQUEST ID: ${request.queueRequest_ID}',
        );

        // Process the request based on media type
        // try {
        //? >[!help] THIS HANDLE FILE UPLOADING
        if (request.mediaType == DocType.file) {
          if (request.files != null && request.files!.isNotEmpty) {
            // Actually upload the files

            await UploadFile(
              parentFolder: request.fileParentFolder,
              Upload_id: request.queueRequest_ID,
              files: request.files!,
              docType: request.mediaType,
            );
            print('LOG[💯 ] QUEUE REQUEST ID: ${request.queueRequest_ID} DONE');
          }
        } //? >[!help] THIS HANDLE FOLDER UPLOADING
        else if (request.mediaType == DocType.folder) {
          if (request.dirPath != null) {
            // Handle folder upload
            await UploadFolder(dirPath: request.dirPath!);
            // print('✅✅✅✅✅✅✅✅');
          }
        }
        // } catch (e) {
        //   print('❌❌❌❌ Error processing queue request: $e');
        //   await Future.delayed(Duration(seconds: 2));
        // }
      } else {
        // Important: avoid busy loop by yielding control back to event loop
        // This prevents the app from becoming unresponsive
        // !>[!warning]: What this dose is that when the UploadQueue is empty it try slowing down the while loop so as to prevent excess use of the CPU|GPU
        await Future.delayed(Duration(seconds: 2));
      }
    }
  }
}

// ignore: non_constant_identifier_names
final UploadNotifierProvider = StateNotifierProvider(
  (ref) => UploadStateNotifier(),
);

class QueueRequest {
  String? fileParentFolder;
  late DocType mediaType;
  List<File>? files;
  String? dirPath;
  late int queueRequest_ID;
  QueueRequest({
    this.fileParentFolder,
    required this.mediaType,
    this.files,
    this.dirPath,
    required this.queueRequest_ID,
  });
}

// class

class StateData {
  late int uploadingProgress;
  late int queueCount;
  String? currentUpload;
  int? uploadingFileCount;
  late DocType docType;
  int? subDirCount;
  int countUP;
  int totalAwait;
  StateData({
    required this.totalAwait,
    required this.uploadingProgress,
    required this.queueCount,
    this.currentUpload,
    this.uploadingFileCount,
    required this.docType,
    this.subDirCount,
    required this.countUP,
  });
}

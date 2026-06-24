import 'package:file_uploader/Custom_Class/DocType.dart';
import 'package:file_uploader/providers/UploadProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class consumer_dialog_Box extends StatelessWidget {
  const consumer_dialog_Box({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        // // final notifier = ref.read(
        // //   UploadNotifierProvider.notifier,
        // // );
        //!👉 ======|Run dialog here|===========
        return SimpleDialog(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              alignment: Alignment.center,
              height: 200,
              width: 200,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ref
                      .watch(UploadNotifierProvider)
                      .when(
                        data: (data) => (data.docType == DocType.file)
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children:
                                    // // (data.totalAwait == 0 &&
                                        // // data.countUP + 1 ==
                                        // //     data.uploadingFileCount &&
                                    (
                                        data.queueCount == 0 &&
                                        data.uploadingProgress == 100)
                                        //>[!INFO]  File uploading Dialog Box UI
                                    ? [Text('Done')]
                                    : [
                                        // Text('total await ${data.totalAwait}'),
                                        Text(
                                          'Number of queue: ${data.queueCount}',
                                        ),
                                        Text(
                                          'File Count: ${data.uploadingFileCount}',
                                        ),
                                        // // Text(
                                        // //   'Uploaded: ${data.countUP + 1}/${data.uploadingFileCount}',
                                        // // ),
                                        SizedBox(height: 30),
                                        LinearProgressIndicator(
                                          value: (data.uploadingProgress / 100),
                                        ),
                                        Align(
                                          alignment: Alignment.center,
                                          child: Text(
                                            'Progress: ${data.uploadingProgress}%',
                                          ),
                                        ),
                                        // // Text(
                                        // //   'Current file: ${data.currentUpload}',
                                        // // ),
                                      ],
                              )
                            //!>[!HINT] Folder Dialog Box UI;
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children:
                                    (
                                      // // data.totalAwait == 0 &&
                                      // //   data.queueCount == 0 &&
                                      // //   data.countUP + 1 ==
                                      // //       data.uploadingFileCount &&
                                      // //   data.uploadingProgress == 100
                                      data.queueCount == 0 &&
                                        data.uploadingProgress == 100
                                        )
                                    ? [Text('done')]
                                    : [
                                        Text('total await ${data.totalAwait}'),
                                        Text(
                                          'Number of queue: ${data.queueCount}',
                                        ),
                                        Text(
                                          'Folder file Count: ${data.uploadingFileCount}',
                                        ),
                                        Text(
                                          'Uploaded: ${data.countUP + 1}/${data.uploadingFileCount}',
                                        ),
                                        SizedBox(height: 30),
                                        LinearProgressIndicator(
                                          value: (data.uploadingProgress / 100),
                                        ),
                                        Align(
                                          alignment: Alignment.center,
                                          child: Text(
                                            'Progress: ${data.uploadingProgress}%',
                                          ),
                                        ),
                                        Text(
                                          'Current file: ${data.currentUpload}',
                                        ),
                                      ],
                              ),
                        //>[!tip]: here implement dialog box view for folder uploading
                        error: (error, stackTrace) => Text('data'),
                        loading: () => CircularProgressIndicator(),
                      ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

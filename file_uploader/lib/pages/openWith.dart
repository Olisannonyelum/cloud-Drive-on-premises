import 'package:file_picker/file_picker.dart';
import 'package:file_uploader/applicationTool.dart/defaultPlayer.dart';
import 'package:file_uploader/applicationTool.dart/docApp.dart';
import 'package:file_uploader/konstants/appConfig.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// 



class OpenWith extends StatelessWidget {
  OpenWith({
    key,
    required this.fileToOpen,
    required this.extensionType,
    required this.openLink,
  });
  String fileToOpen;
  String extensionType;
  String openLink;

  whatFileType WhatFile_is_this() {
    // [].any((element) => extensionType = element);
    if (Appconfig.archive_disk_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.archivedDisk;
    } //....
    else if (Appconfig.audio_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.audio;
    } //....
    else if (Appconfig.code_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.codeFile;
    } //...
    else if (Appconfig.document_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.doc;
    }
    //....
    else if (Appconfig.executable_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.executable;
    }
    //....
    else if (Appconfig.image_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.image;
    }
    //....
    else if (Appconfig.video_extensions.any(
      (element) => element == extensionType,
    )) {
      print('✅✅✅✅✅✅....${extensionType.trim()}');
      return whatFileType.video;
    }

    return whatFileType.none;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Builder(
        builder: (context) {
          Map<whatFileType, dynamic> OpenAs = {
            whatFileType.video: HttpVideoPlayer(url:openLink),
            whatFileType.image: Image.network(openLink),
            whatFileType.archivedDisk: 'archive-Widget()',
            whatFileType.audio: 'audio-Widget()',
            whatFileType.codeFile: 'codefile-Widget()',
            // whatFileType.doc: SfPdfViewer.network(openLink),
            whatFileType.doc: Docapp(extensionType: extensionType, openFile: openLink),
            whatFileType.executable: 'executable-Widget()',
            whatFileType.system: 'system-Widget()',
          };
      
          whatFileType type = this.WhatFile_is_this();
          print('${type}✅✅✅✅✅✅$extensionType');
          print(Appconfig.video_extensions);
      
          return Container(
            height: double.infinity,
            width: double.infinity,
            alignment: Alignment.center,
            padding: EdgeInsets.all(10),
            child: (whatFileType.none != type)
                ? OpenAs[type]
                : Center(child: Text('NONE')),
          );
        },
      ),
    );
  }
}

enum whatFileType {
  none,
  video,
  audio,
  doc,
  codeFile,
  executable,
  archivedDisk,
  image,
  system,
}

/*
if (Appconfig.archive_disk_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.archivedDisk;
    } //....
    else if (Appconfig.audio_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.audio;
    } //....
    else if (Appconfig.code_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.codeFile;
    } //...
    else if (Appconfig.document_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.doc;
    }
    //....
    else if (Appconfig.executable_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.executable;
    }
    //....
    else if (Appconfig.image_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.image;
    }
    //....
    else if (Appconfig.video_extensions.any(
      (element) => extensionType == element,
    )) {
      return whatFileType.video;
    }
    

    return whatFileType.none;
 */

/*
[
          {
            'extList': Appconfig.audio_extensions,
            'whatType': whatFileType.audio,
          },
          {
            'extList': Appconfig.archive_disk_extensions,
            'whatType': whatFileType.archivedDisk,
          },
          {
            'extList': Appconfig.code_extensions,
            'whatType': whatFileType.executable,
          },
          {
            'extList': Appconfig.document_extensions,
            'whatType': whatFileType.doc,
          },
          {
            'extList': Appconfig.executable_extensions,
            'whatType': whatFileType.executable,
          },
          {
            'extList': Appconfig.image_extensions,
            'whatType': whatFileType.image,
          },
          {
            'extList': Appconfig.system_misc_extensions,
            'whatType': whatFileType.system,
          },
          {
            'extList': Appconfig.video_extensions,
            'whatType': whatFileType.video,
          },
        ]
        .where((e) {
          List<String> ext = e['extList'] as List<String>;
          return ext.any((element) => element == extensionType);
        })
        .toList()
        .first;
    return whatFileType.none;
 */

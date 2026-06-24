import 'dart:async';
import 'dart:io';
import 'package:file_uploader/Custom_Class/DocType.dart';
import 'package:file_uploader/Custom_Class/folder_details.dart';
import 'package:file_uploader/Custom_widget/consumer_dialog__box.dart';
import 'package:file_uploader/providers/UploadProvider.dart';
import 'package:file_uploader/providers/valueListener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:math' as math;
import 'dart:collection' as collection_;

class Testingpage extends ConsumerStatefulWidget {
  Testingpage({super.key, this.current_folder});
  String? current_folder;

  @override
  ConsumerState<Testingpage> createState() => _TestingpageState();
}

class _TestingpageState extends ConsumerState<Testingpage> {
  //?: =====|METHOD DEFINITION |========
  //**************** LOGIC FOR CLEARING TEMP ************ */
  Future<void> Clear_temp() async {
    await FilePicker.clearTemporaryFiles();
    this.PFileList.clear();
    this._files.clear();
    this.folderDetails = null;
    this.dirPath = null;
    FileUploadListener.value = !FileUploadListener.value;
  }

  //************** LOGIC FOR PICKING FILE *****************
  Future<void> Pick_file() async {
    //todo: this notifier the selected section base on it decision on what to display on it list (file/folder)
    this.is_this_file = true;
    this._docType = DocType.file;
    //todo: When permission is granted we should clear previous temp cash before making folder pick
    // await FilePicker.clearTemporaryFiles();
    await Clear_temp();
    FilePickerResult? result = await FilePicker.pickFiles(
      allowMultiple: enableMultipleSelect,
      type: (_fileType == null) ? FileType.any : _fileType!,
      allowedExtensions: (this.extentionType == null)
          ? null
          : [this.extentionType!],
    );
    if (result != null) {
      _files.addAll(result!.files.map((e) => File(e.path!)).toList());
      PFileList.addAll(result.files);
    }
    //todo: trigger the value listener builder to update the UI
    FileUploadListener.value = !FileUploadListener.value;
  }

  //***************** LOGIC FOR PICKING FOLDER ***********************
  Future<void> Pick_folder() async {
    String? FolderPath;
    // // int sizes = 0; //! delete this
    //todo: this notifier the selected section base on it decision on what to display on it list (file/folder)
    /* 
    *>[!ATTENTIONS]
    the "variable is_this_file": this is use by the value builder to make selection build on File list Or Folder list
    */
    this.is_this_file = false;
    this._docType = DocType.folder;
    final status = await Permission.manageExternalStorage.request();

    if (status.isGranted) {
      //todo: When permission is granted we should clear previous temp cash before making folder pick
      // ============================
      //*>[!ATTENTION] instead of clearing all the Global variable using the clear method instead clear a File type related type
      // await this.Clear_temp();
      this._fileTypes.clear();
      FolderPath = await FilePicker.getDirectoryPath();
      print('Path: $FolderPath');
      //>[!todo] providing the directory path to the global variable
      this.dirPath = FolderPath;

      if (FolderPath != null && FolderPath!.isNotEmpty) {
        Directory dir = Directory(FolderPath!);
        //! LOGIC FOR UPLOADING SHOULD START HERE
        //todo FolderDetails action here
        this.folderDetails = FolderDetails.fromDirectory(dir: dir!);
        //todo: trigger the value listener builder to update the UI
        FileUploadListener.value = !FileUploadListener.value;
      }
    } else {
      print('Storage permission denied');
    }
  }

  //*************** UPLOADING FILE ************* */


  //? :======| Variable definition | =======
  String? name;
  String? extentionType;
  List<String> extentionTypes = [
    'any',
    'mp4',
    'mp3',
    'png',
    'jpg',
    'py',
    'mkv',
  ];
  final List<FileType> _fileTypes = [
    FileType.any,
    FileType.audio,
    FileType.custom,
    FileType.image,
    FileType.media,
    FileType.video,
  ];
  String? dirPath;
  //? >[!hint] this represent one selected folder at a time
  //?and this is use for UI only
  FolderDetails? folderDetails;
  FileType? _fileType;
  // List<String> files_ = [];
  GlobalKey statefulKey = GlobalKey();
  int count = 0;
  bool enableMultipleSelect = false;
  PlatformFile? file;
  //? this is for uploading logic
  List<File> _files = [];
  //? this is for UI
  List<PlatformFile> PFileList = [];
  // ignore: non_constant_identifier_names
  // ignore: non_constant_identifier_names
  bool is_this_file =
      true; //! 👉 Note: this is not in use i replace this with DocType as shown below
  DocType _docType = DocType.file;
  // todo ======================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: ValueListenableBuilder(
        valueListenable: FileUploadListener,
        builder: (context, value, child) {
          // // print(
          // //   'is folderDetail null ${folderDetails == null}👉👉👉👉👉is filelist empty: ${_files.isEmpty}',
          // // );
          return (this.folderDetails == null && this._files.isEmpty)
              ? SizedBox.shrink()
              //! 👉👉👉👉👉 FLOATING ACTION BUTTON. this show only when a file to be uploaded is selected
              : Consumer(
                  builder: (context, ref, child) {
                    final watchTrigger = ref
                        .watch(UploadNotifierProvider)
                        .value;
                    // print('❌❌❌❌❌${watchTrigger.}');
                    final upload_notifier = ref.read(
                      UploadNotifierProvider.notifier,
                    );
                    return Badge(
                      label: (watchTrigger != null)
                          ? Text('${watchTrigger.queueCount + 1}')
                          : Text(''),
                      isLabelVisible:
                          (watchTrigger?.queueCount == 0 &&
                              watchTrigger?.uploadingProgress == 100)
                          ? false
                          : true,
                      smallSize: 10,
                      child: FloatingActionButton(
                        onPressed: () {
                          //❌>[!Danger] Change this when we switch to Consumer builder
                          // final upload_notifier = ref.read(
                          //   UploadNotifierProvider.notifier,
                          // );
                          //todo: ========| FILE UPLOADING ACTION START HERE | ==========
                          // // ! 👉 this condition is not necessary because the condition have been checked
                          print(
                            'THE NUMBER OF FILE IS 💯💯 ${this._files.length}',
                          );
                          if (this._files.isNotEmpty) {
                            if (_docType == DocType.file) {
                              upload_notifier.Upload(
                                parentFolder: widget.current_folder,
                                mediaType: _docType,
                                files: this._files,
                              );
                            }
                          } else if (this.dirPath != null) {
                            //! >[!todo]: Perform Folder uploading here
                            print('the type is ${_docType}');
                            upload_notifier.Upload(
                              parentFolder: widget.current_folder,
                              mediaType: _docType,
                              dirPath: this.dirPath,
                            );
                          }
                          // // (this._docType == DocType.file)?upload_notifier.Upload(mediaType: _docType,)
                          showDialog(
                            context: context,
                            //! 👉 ===| CONSUMER BASE DIALOG |===
                            builder: (context) => consumer_dialog_Box(),
                          );
                        },
                        child: FaIcon(FontAwesomeIcons.upload),
                      ),
                    );
                  },
                );
        },
      ),
      appBar: AppBar(),
      body: SafeArea(
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Configuration'),
                SizedBox(height: 20),
                Text('file to upload to: ${this.widget.current_folder?? 'None'}'),
                SizedBox(height: 20),
                Text('Extention Type'),
                DropdownMenu<String>(
                  onSelected: (value) => this.extentionType = value,
                  width: 300,
                  dropdownMenuEntries: [
                    ...List.generate(
                      extentionTypes.length,
                      (index) => DropdownMenuEntry(
                        value: extentionTypes[index],
                        label: extentionTypes[index].toUpperCase(),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Text('MediaType'),
                DropdownMenu<FileType>(
                  onSelected: (value) => this._fileType = value,
                  width: 300,
                  dropdownMenuEntries: [
                    ...List.generate(
                      _fileTypes.length,
                      (index) => DropdownMenuEntry(
                        value: _fileTypes[index],
                        label: _fileTypes[index].name,
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: 40,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Enable Multiple File Select'),
                    Switch(
                      value: enableMultipleSelect,
                      onChanged: (value) => setState(() {
                        enableMultipleSelect = value;
                      }),
                    ),
                  ],
                ),
                Divider(),
                Text('Action'),
                // // Table(
                // //   children: [
                // //     TableRow(
                // //       children: [
                // //         TextButton(onPressed: () {}, child: Text('Pick File')),
                // //         TextButton(onPressed: () {}, child: Text('Pick Folder')),
                // //         // TextButton(onPressed: (){}, child: Text('Clear TempFile'))
                // //       ],
                // //     ),
                // //   ],
                // // ),
                SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.start,
                  // runAlignment: WrapAlignment.start,
                  spacing: 40,
                  children: [
                    //todo: Pick File
                    OutlinedButton(
                      onPressed: () async => await Pick_file(),
                      child: Text('Pick File'),
                    ),
                    //todo: Pick Folder
                    OutlinedButton(
                      onPressed: () async => await Pick_folder(),
                      child: Text('Pick Folder'),
                    ),
                    //todo: Clear Temp
                    OutlinedButton(
                      onPressed: () async => await this.Clear_temp(),
                      child: Text('Clear TempFile'),
                    ),
                  ],
                ),

                Divider(),
                Text('Selected Result'),
                ValueListenableBuilder(
                  valueListenable: FileUploadListener,
                  builder: (context, value, child) {
                    print(name);
                    return SingleChildScrollView(
                      child: LimitedBox(
                        maxHeight: MediaQuery.of(context).size.height,
                        child: FractionallySizedBox(
                          heightFactor: .5,
                          //todo: A logic that make decision on what the ListView should display, wether it a file or a folder
                          child: (_docType == DocType.file)
                              ? ListView.builder(
                                  itemCount: PFileList.length,
                                  itemBuilder: (context, index) => Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'File $index: ${PFileList[index].name}',
                                      ),
                                      Text('Path: ${PFileList[index].path}'),
                                      Text(
                                        'Type: ${PFileList[index].extension}',
                                      ),
                                      Text('Size: ${PFileList[index].size}'),
                                      Divider(),
                                    ],
                                  ),
                                )
                              //todo: logic to handle if folderDetail is not null
                              : (this.folderDetails != null)
                              ? ListTile(
                                  leading: FaIcon(FontAwesomeIcons.folderOpen),
                                  title: Text('Folder: ${folderDetails!.name}'),
                                  trailing: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('Size: ${folderDetails!.size}'),
                                      Text('Items: ${folderDetails!.items}'),
                                      Text(
                                        'SubFolder: ${folderDetails?.subFolder ?? 'N/A'}',
                                      ),
                                    ],
                                  ),
                                  subtitle: Text('${folderDetails!.path}'),
                                )
                              : SizedBox.shrink(),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

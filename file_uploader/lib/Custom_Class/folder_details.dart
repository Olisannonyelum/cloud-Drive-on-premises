// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

class FolderDetails {
  String name;
  int size;
  int items;
  String path;
  int? subFolder;
  FolderDetails({
    required this.name,
    required this.size,
    required this.items,
    required this.path,
    this.subFolder,
  });
  factory FolderDetails.fromDirectory({required Directory dir}) {
    int items_ = dir.listSync().length;
    String name_ = dir.path.toString().split('/').last;
    String path_ = dir.path;
    int size_ = 0;
    int? subFolder_count;
    //>[!info] A list containing only file type no directory
    var withOutfolder = dir
        .listSync()
        .where(
          (element) =>
              element.statSync().type != FileSystemEntityType.directory,
        )
        .toList();

    //>[!info] A list containing only  directory
    var withfolderOnly = dir
        .listSync()
        .where(
          (element) =>
              element.statSync().type == FileSystemEntityType.directory,
        )
        .toList();
    //>[!hint] This iterate through file so it can make calculation on each file size
    withOutfolder
        .map((e) {
          return File(e.path).lengthSync();
        })
        .toList()
        .map((e) {
          size_ += e;
          // print(size);
          return e;
        })
        .toList();

    return FolderDetails(name: name_, size: size_, items: items_, path: path_, subFolder: withfolderOnly.length);
  }

  // // int get_size(Directory dir) {
  // //   int size = 0;
  // //   dir
  // //       .listSync()
  // //       .map((e) {
  // //         return File(e.path).lengthSync();
  // //       })
  // //       .toList()
  // //       .map((e) {
  // //         size += e;
  // //         // print(size);
  // //         return e;
  // //       })
  // //       .toList();

  // //   return size;
  // // }

  FolderDetails copyWith({
    String? name,
    int? size,
    int? items,
    String? path,
    int? subFolder,
  }) {
    return FolderDetails(
      name: name ?? this.name,
      size: size ?? this.size,
      items: items ?? this.items,
      path: path ?? this.path,
      subFolder: subFolder ?? this.subFolder,
    );
  }
}





/*
ElevatedButton(
              child: Text('select file'),
              onPressed: () async {
                print('object');
                FilePickerResult? result = await FilePicker.pickFiles(
                  type: FileType.image,
                  allowMultiple: true,
                );
                if (result != null) {
                  try {
                    File file = File(result.files.single.path!);
                    // // provide all files
                    // // print('This here is the file : ${result.names}');
                    this.setState(() {
                      name = file.path;
                    });
                  } on StateError catch (e) {
                    //TODO: this handle multiple file
                    setState(() {
                      files_.addAll(result.files.map((e) => e.name).toList());
                    });
                  }
                } else {
                  //   // User canceled the picker
                }
              },
            ),
            Text('$name'),
            Text('Files'),
            LimitedBox(
              maxHeight: 100,
              child: ListView.builder(
                itemBuilder: (context, index) => Text(files_[index]),
                itemCount: files_.length,
              ),
            ),
            IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(FontAwesomeIcons.backward),
            ),
            IconButton(
              onPressed: () async {
                await FilePicker.clearTemporaryFiles();
                setState(() {
                  files_.clear();
                  name = '';
                });
              },
              icon: FaIcon(FontAwesomeIcons.recycle),
            ),
 */
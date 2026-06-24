// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class FolderContent {
  // String folder;
  String openFile;
  String name;
  int id;
  DateTime Created;
  DateTime updated;
  String extensionType;
  FolderContent({
    // required this.folder,
    required this.id,
    required this.name,
    required this.Created,
    required this.openFile,
    required this.updated,
    required this.extensionType,
  });

  // // Fetchfolder copyWith({
  // //   String? folder,
  // //   String? name,
  // //   DateTime? Created,
  // //   DateTime? update,
  // //   String? extensionType,
  // // }) {
  // //   return Fetchfolder(
  // //     folder: folder ?? this.folder,
  // //     name: name ?? this.name,
  // //     Created: Created ?? this.Created,
  // //     update: update ?? this.update,
  // //     extensionType: extensionType ?? this.extensionType,
  // //   );
  // // }

  // Map<String, dynamic> toMap() {
  //   return <String, dynamic>{
  //     // 'folder': folder,
  //     'name': name,
  //     'Created': Created.millisecondsSinceEpoch,
  //     'update': update.millisecondsSinceEpoch,
  //     'extensionType': extensionType,
  //   };
  // }

  factory FolderContent.fromMap(Map<String, dynamic> map) {
    return FolderContent(
      // folder: map['folder'] as String,
      openFile: map['openFile'] as String,
      id: map['id'] as int,
      name: map['name'] as String,
      Created: DateTime.parse(map['createdTime']),
      // Created: DateTime.fromMillisecondsSinceEpoch(map['Created'] )
      updated: DateTime.parse(map['updatedTime']),
      extensionType: map['extensionType'] as String,
    ); // 2026-06-10T15:12:57.756485Z
  }

  // String toJson() => json.encode(toMap());

  factory FolderContent.fromJson(String source) =>
      FolderContent.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Fetchfolder( name: $name, Created: $Created, update: $updated, extensionType: $extensionType)';
  }
}

/*
 {
            "id": 1,
            "folder": "root",
            "name": "b6ca56f3-6fb8-4e27-bae5-9751de7cb649",
            "createdTime": "2026-06-10T15:12:57.756437Z",
            "updatedTime": "2026-06-10T15:12:57.756485Z",
            "file": "/pictures/b6ca56f3-6fb8-4e27-bae5-9751de7cb649_UoAbfD6.jpg",
            "extensionType": "jpg"
        },
 */

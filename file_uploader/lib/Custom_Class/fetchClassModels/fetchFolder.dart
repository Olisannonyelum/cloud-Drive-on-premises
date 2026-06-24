// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Fetchfolder {
  int id;
  String content;
  String name;
  Fetchfolder({required this.content, required this.name, required this.id});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content, 'name': name};
  }

  factory Fetchfolder.fromMap(Map<String, dynamic> map) {
    return Fetchfolder(
      id: map['id'] as int,
      content: map['content'] as String,
      name: map['name'] as String,
    );
  }

  String toJson() => json.encode(toMap());
}

/*
  {
        "id": 1,
        "content": "http://127.0.0.1:8000/retrieve_content/1/",
        "name": "root"
    },
 */

import 'package:dio/dio.dart';
import 'package:file_uploader/konstants/appConfig.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:go_router/go_router.dart';

class FolderWidget extends StatelessWidget {
  FolderWidget({
    // // required context,
    required this.editingController,
    required this.name,
    required this.path,
    required this.id,
    //!>[!ATTENTION] A means of passing the setState((){}) method from the file page
    this.refresh,
  });
  // // late BuildContext context;
  TextEditingController editingController;
  int id;
  String name;
  String path;
  Future<void> Function()? refresh;

  Future<void> performDelete() async {
    Dio dio = Dio();
    String uri = '${Appconfig.domainName}/delete-folder/${id}/';
    try {
      Response response = await dio.delete(uri);
      print(response.statusMessage ?? 'None');
      print(response.statusCode);
      if (response.statusCode != null) {
        if (response.statusCode == 204) {
          print('Gooooooood');
          if (this.refresh != null) {
            this.refresh!();
          }
        }
      }
    } on DioException catch (e) {
      print(e.message);
      print(e.response?.statusCode ?? '...............');
    }
  }

  Future<void> submitRenameRequest({required String folderName}) async {
    Dio dio = Dio();
    String url = '${Appconfig.domainName}/update-folder/${id}/';
    try {
      Response respond = await dio.put(url, data: {'name': folderName});
      refresh!();
      // // if (respond.statusCode == 201) {
      // // }
    } on DioException catch (e) {
      print('${e} ERROR THIS IS THE ERROR......');
    }
  }

  Future<void> folderMenueAction({
    required BuildContext context,
    required Map<String, dynamic> options,
  }) async {
    //!>[!Action Base Logic 🗑]
    //?>[!Delete Action]
    if (options['action'] == ActionSheetType.delete) {
      performDelete();
    }
    //?>[!Rename Action]
    if (options['action'] == ActionSheetType.rename) {
      // // String uri = '${Appconfig.domainName}/.../';
        showDialog(
          context: context,
          builder: (context) => SimpleDialog(
            children: [
              Container(
                height: 100,
                width: 100,
                alignment: Alignment.center,
                padding: EdgeInsets.all(10),
                child: TextField(
                  controller: editingController,
                  showCursor: true,
                  decoration: InputDecoration(
                    hint: Text('Folder Name'),
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
              Row(
                spacing: 20,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FilledButton(
                    onPressed: () {
                      context.pop();
                      // _editingController.text = '';
                    },
                    child: Text('Cancel'),
                  ),
                  FilledButton(
                    onPressed: () async {
                      // print("${this.editingController.text}.............");
                      // print(_editingController.text);
                      if (editingController.text.isNotEmpty) {
                         submitRenameRequest(
                          folderName: editingController.text,
                        );
                        // print('${_editingController.text}...............');
                      }
                      editingController.text = '';
                      context.pop();
                    },
                    child: Text('Submit'),
                  ),
                ],
              ),
            ],
          ),
        );
      
    }
  }

  @override
  Widget build(context) {
    return Container(
      alignment: Alignment.center,
      child: ListTile(
        onLongPress: () async {
          var options = await showCupertinoModalPopup(
            context: context,
            builder: (context) => CupertinoActionSheet(
              actions: [
                CupertinoActionSheetAction(
                  onPressed: () {
                    context.pop({'action': ActionSheetType.delete, 'id': id});
                  },
                  child: Text('Delete'),
                ),
                CupertinoActionSheetAction(
                  onPressed: () {
                    context.pop({'action': ActionSheetType.rename, 'id': id});
                  },
                  child: Text('Rename'),
                ),
              ],
            ),
          );
          //*>[!ATTENTION]: This where the logic is called

          this.folderMenueAction(options: options, context: context);
        },
        onTap: () {
          // context.push('/folderContent', extra: {'path': path});
          context.push(
            '/folderContent?path=${path}&folder=${name}',
            extra: {'path': path, 'folder': name},
          );
        },
        leading: FaIcon(
          FontAwesomeIcons.folderOpen,
          size: 50,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text('${name}'),
        titleTextStyle: TextStyle(
          fontSize: 15,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

enum ActionSheetType { delete, rename, move, cut }

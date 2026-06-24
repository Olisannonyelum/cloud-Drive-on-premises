import 'package:dio/dio.dart';
import 'package:file_uploader/konstants/appConfig.dart';
import 'package:file_uploader/reusableWidgets/FolderWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FolderitemWidget extends StatelessWidget {
  FolderitemWidget({
    required this.editingController,
    required this.id,
    required this.openFile,
    super.key,
    required this.created,
    required this.extensionType,
    required this.name,
    required this.updated,
    required this.refresh,
  });
  int id;
  String openFile;
  String created;
  String updated;
  String name;
  String extensionType;
  Future<void> Function() refresh;
  TextEditingController editingController;

  Future<void> performDelete() async {
    Dio dio = Dio();
    String url = '${Appconfig.domainName}/delete-folder-content/${id}/';
    try {
      Response response = await dio.delete(
        url,
        data: {'extension': extensionType},
      );
      if (response.statusCode != null) {
        if (response.statusCode == 204) {
          print('Gooooooood');
          if (this.refresh != null) {
            this.refresh!();
          }
        }
      }
    } on DioException catch (e) {
      print('Performing Delete ERROR ❌❌❌');
    }
  }

  Future<void> performRename({required String fileName}) async {
    Dio dio = Dio();
    String url =
        '${Appconfig.domainName}/rename-folderContent/${id}/?ext=${extensionType}';
    try {
      Response respond = await dio.put(url, data: {'name': fileName});
      refresh!();
      // // if (respond.statusCode == 201) {
      // // }
    } on DioException catch (e) {
      print('${e}❌❌❌ ERROR THIS IS THE ERROR......');
    }
  }

  void performAction({
    required Map<String, ActionSheetType> action,
    required BuildContext context,
  }) {
    if (action['action'] == ActionSheetType.delete) {
      print('performing deleting');
      performDelete();
      //Todo perform delete action
    } else if (action['action'] == ActionSheetType.rename) {
      //Todo perform rename action
      print('performing renaming');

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
                  hint: Text('New Name'),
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
                    print("${this.editingController.text}.............");
                    print(editingController.text);
                    if (editingController.text.isNotEmpty) {
                      await this.performRename(
                        fileName: editingController.text,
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
  Widget build(BuildContext context) {
    return ListTile(
      onLongPress: () async {
        Map<String, ActionSheetType> actionResponse =
            await showCupertinoModalPopup(
              context: context,
              builder: (context) => CupertinoActionSheet(
                actions: [
                  CupertinoActionSheetAction(
                    onPressed: () {
                      context.pop({'action': ActionSheetType.delete});
                    },
                    child: Text('Delete'),
                  ),
                  CupertinoActionSheetAction(
                    onPressed: () {
                      context.pop({'action': ActionSheetType.rename});
                    },
                    child: Text('Rename'),
                  ),
                ],
                cancelButton: CupertinoActionSheetAction(
                  isDestructiveAction: true,
                  onPressed: () {
                    context.pop();
                  },
                  child: Text('Cancel'),
                ),
              ),
            );
        if (actionResponse != null) {
          print('This is it ${actionResponse} this is the id: ${id}');
          this.performAction(action: actionResponse, context: context);
        }
      },
      // onTap: () => context.push('/openWith?openLink=${this.openFile}&ext=${this.extensionType}'),
      onTap: () => context.push('/openWith',
        extra: {
          'openLink': "${openFile}?ext=${extensionType}",
          'ext': extensionType
        }
      ),
      leading: Icon(Icons.file_copy, size: 60),
      title: Text(name),
      trailing: Text("${updated}"),
      subtitle: Align(
        alignment: Alignment.bottomLeft,
        child: Text(extensionType),
      ),
    );
  }
}

/*
ng name;
  DateTime Created;
  DateTime update;
  String extensionType;
 */

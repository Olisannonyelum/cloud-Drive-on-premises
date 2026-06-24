import 'package:file_uploader/Custom_Class/fetchClassModels/fetchFolder.dart';
import 'package:file_uploader/konstants/appConfig.dart';
import 'package:file_uploader/reusableWidgets/FolderWidget.dart';
import 'package:file_uploader/providers/Floating_navigation_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';

class Files_widget extends ConsumerStatefulWidget {
  const Files_widget({super.key});

  @override
  ConsumerState<Files_widget> createState() => _Files_widgetState();
}

class _Files_widgetState extends ConsumerState<Files_widget> {
  List<Fetchfolder> folders = [];

  late TextEditingController _editingController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _editingController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _editingController.dispose();
    super.dispose();
  }

  //*>[!ATTENSION]: Handling the dialog box submission
  Future<void> submit({required String folderName}) async {
    Dio dio = Dio();
    String url = '${Appconfig.domainName}/create-folder/';
    try {
      Response respond = await dio.post(url, data: {'name': folderName});
      if (respond.statusCode == 201) {
        this.setState(() {});
      }
    } on DioException catch (e) {
      print('${e} ERROR THIS IS THE ERROR......');
    }
  }

  //*>[!INFO]: For builder
  Future<List<Fetchfolder>> StartUPfetchData() async {
    String url = '${Appconfig.domainName}/viewFiles/';
    Dio dio = Dio();
    // List<Fetchfolder> folders = [];
    folders.clear();
    try {
      // await Future.delayed(Duration(seconds: 1));
      Response response = await dio.get(url);
      List data = response.data as List;
      data.map((e) => folders.add(Fetchfolder.fromMap(e))).toList();
      print("${response}.................");
      return folders;
    } catch (e) {
      print("${e}❌❌❌❌");
    }
    return [];
  }

  //*>[!INFO]: For Refresh indicator
  Future<void> fetchData() async {
    this.setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    //!>[!ATTENTION]: This is to make sure that the floating navigation bar appear visible every time it rebuild
    // // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    // //   print('........................');
    // //   ref.read(floating_navigation_listener_doShow.notifier).state = true;
    // // });
    // // double previous = 0;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // context.push('/testing/${null}');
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
                    controller: _editingController,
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
                        _editingController.text = '';
                      },
                      child: Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: () async {
                        // print(_editingController.text);
                        if (_editingController.text.isNotEmpty) {
                          await submit(folderName: _editingController.text);
                          print('${_editingController.text}...............');
                        }
                        _editingController.text = '';
                        context.pop();
                      },
                      child: Text('Submit'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
        child: Icon(FontAwesomeIcons.plus),
      ),
      body: NotificationListener<ScrollNotification>(
        // // onNotification: (notification) {
        // //   double current = notification.metrics.pixels;
        // //   if (current > previous) {
        // //     print('Scrolling Down');
        // //     ref.read(floating_navigation_listener_doShow.notifier).state =
        // //         false;
        // //   } else if (previous > current) {
        // //     print('Scrolling Up');
        // //     ref.read(floating_navigation_listener_doShow.notifier).state = true;
        // //     // previous = 0;
        // //   }
        // //   previous = current;
        // //   // print('Listing ${notification.metrics.pixels}');

        // //   return false;
        // // },
        child: RefreshIndicator(
          onRefresh: this.fetchData,
          child: Builder(
            builder: (context) {
              return FutureBuilder(
                future: this.StartUPfetchData(),
                builder: (context, asyncSnapshot) {
                  //>[!ATTENTION] when connection finish loading
                  if (asyncSnapshot.connectionState == ConnectionState.done) {
                    return ListView.builder(
                      physics: const ClampingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      itemCount: folders.length,
                      itemBuilder: (context, index) => FolderWidget(
                        // // context: context,
                        editingController: _editingController,
                        refresh: this.fetchData,
                        id: folders[index].id,
                        name: folders[index].name,
                        path: folders[index].content,
                      ),
                    );
                  } //>[!ATTENTION]
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  // // if (asyncSnapshot.connectionState == ConnectionState.){
                  // //   return Center(child: Text('ERROR'),);
                  // // }
                  return Center(child: Text('ERROR'));
                },
              );
            },
          ),
        ),
      ),
    );
  }
}



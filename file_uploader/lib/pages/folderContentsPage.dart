import 'package:dio/dio.dart';
import 'package:file_uploader/Custom_Class/fetchClassModels/folderContentClass.dart';
import 'package:file_uploader/reusableWidgets/folderItemWidget.dart';
import 'package:file_uploader/providers/Floating_navigation_listener.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod/legacy.dart';

class FolderContentsPage extends ConsumerStatefulWidget {
  FolderContentsPage({
    super.key,
    required String this.path,
    required this.parentFolder,
  });
  String path;
  String parentFolder;
  @override
  ConsumerState<FolderContentsPage> createState() => _FolderContentsState();
}

class _FolderContentsState extends ConsumerState<FolderContentsPage> {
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

  Future<void> refresh() async {
    this.setState(() {});
  }

  List<FolderContent> allFiles = [];
  Future<void> fetch() async {
    allFiles.clear();
    String url = widget.path;
    Dio dio = Dio();
    List<String> fileType = [
      'images', // []<Map>
      'otherFiles',
      'codeFiles',
      'executable',
      'archive',
      'documents',
      'videos',
      'audios',
    ];
    // response.data --> {value: [], value2: []}
    try {
      List holder = [];
      Response response = await dio.get(url);
      for (String data in fileType) {
        holder.addAll(response.data[data]);
      }
      holder.map((e) => allFiles.add(FolderContent.fromMap(e))).toList();
      print("------------->${allFiles}");
      // setState(() {});
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      print('........................');
      ref.read(floating_navigation_listener_doShow.notifier).state = true;
    });
    double previous = 0;
    return Scaffold(
      floatingActionButton: Flow(
        delegate: FolderContentDelegate(),
        children: [
          FloatingActionButton(
            onPressed: () {},
            child: Icon(FontAwesomeIcons.plus),
          ),
          FloatingActionButton(
            onPressed: () {
              context.push('/testing/${widget.parentFolder}');
            },
            child: Icon(FontAwesomeIcons.file),
          ),
          FloatingActionButton(
            onPressed: () {},
            child: Icon(FontAwesomeIcons.folder),
          ),
        ],
      ),
      appBar: AppBar(
        title: FilledButton(
          onPressed: () {
            context.pop();
          },
          child: Text('/${widget.parentFolder}'),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: refresh,
        //![!FIX]
        child: NotificationListener<ScrollNotification>(
          //?[!ATTENTION]: Not in use at the moment that is why it commented
          // onNotification: (notification) {
          //   double current = notification.metrics.pixels;
          //   if (current > previous) {
          //     print('Scrolling Down');
          //     ref.read(floating_navigation_listener_doShow.notifier).state =
          //         false;
          //   } else if (previous > current) {
          //     print('Scrolling Up');
          //     ref.read(floating_navigation_listener_doShow.notifier).state =
          //         true;
          //     // previous = 0;
          //   }
          //   previous = current;
          //   // print('Listing ${notification.metrics.pixels}');

          //   return false;
          // },
          //*>[!ATTENTION]
          child: FutureBuilder(
            future: this.fetch(),
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              if (asyncSnapshot.connectionState == ConnectionState.done) {
                return ListView.builder(
                  itemCount: this.allFiles.length,
                  itemBuilder: (context, index) => FolderitemWidget(
                    openFile: allFiles[index].openFile,
                    editingController: _editingController,
                    refresh: this.refresh,
                    id: allFiles[index].id,
                    extensionType: allFiles[index].extensionType,//Remove any whit space
                    name: allFiles[index].name,
                    created: '${allFiles[index].Created.day}',
                    updated:
                        '${allFiles[index].updated.day}/${allFiles[index].updated.month}/${allFiles[index].updated.year}',
                  ),
                );
              }
              return Center(child: Text('ERROR'));
            },
          ),
        ),
      ),
    );
  }
}

class FolderContentDelegate extends FlowDelegate {
  FolderContentDelegate();

  @override
  Size getSize(BoxConstraints constraints) {
    // TODO: implement getSize
    // return super.getSize(constraints);
    return Size(100, 400);
  }

  @override
  void paintChildren(FlowPaintingContext context) {
    final baseIndex = context.childCount - 1;
    final baseHeight = context.getChildSize(baseIndex)!.height;
    final baseY = context.size.height - baseHeight - 10;
    final baseSize = context.getChildSize(baseIndex)!;
    final baseX = context.size.width - baseSize.width - 10;

    for (int i = 0; i < context.childCount; i++) {
      final childIndex = context.childCount - 1 - i;
      final offset = (context.getChildSize(childIndex)!.height + 12) * i * 1;
      final dx = offset;
      final dy = -offset;
      context.paintChild(
        childIndex,
        transform: Matrix4.translationValues(baseX, baseY + dy, 0),
      );
    }
  }

  @override
  bool shouldRepaint(covariant FolderContentDelegate oldDelegate) {
    // return oldDelegate.value != value;
    return true;
  }
}

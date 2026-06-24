import 'package:file_uploader/pages/TestingPage.dart';
import 'package:file_uploader/pages/add.dart';
import 'package:file_uploader/applicationTool.dart/defaultPlayer.dart';
import 'package:file_uploader/applicationTool.dart/videoPlay.dart';
import 'package:file_uploader/applicationTool.dart/vlc.dart';
import 'package:file_uploader/pages/blureEffect.dart';
import 'package:file_uploader/pages/files.dart';
import 'package:file_uploader/pages/folderContentsPage.dart';
import 'package:file_uploader/pages/home.dart';
import 'package:file_uploader/pages/openWith.dart';
import 'package:file_uploader/pages/shared.dart';
import 'package:file_uploader/providers/ActivateBlur.dart';
import 'package:file_uploader/reusableWidgets/CustomFloatingNavigationBar.dart';
import 'package:file_uploader/reusableWidgets/Re_ButtomNavigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:go_router/go_router.dart';
// import 'package:media_kit/media_kit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Necessary initialization for package:media_kit.
  // MediaKit.ensureInitialized();
  runApp(const ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: _routerConfig,
    );
  }
}

GoRouter _routerConfig = GoRouter(
  initialLocation: '/folder', //'/testing'
  routes: [
    GoRoute(
      path: '/testing/:current_folder',
      builder: (context, state) =>
          Testingpage(current_folder: state.pathParameters['current_folder']),
    ),
    GoRoute(
      path: '/openWith',
      builder: (context, state) {
        Map routeData = state.extra as Map;
        return OpenWith(
          fileToOpen: routeData['openLink']!,
          extensionType: routeData['ext']!,
          openLink: routeData['openLink']!,
        );

        // return OpenWith(
        //   fileToOpen: state.uri.queryParameters['openLink']!,
        //   extensionType: state.uri.queryParameters['ext']!,
        //   openLink: state.uri.queryParameters['openLink']!,
        // );
      },
    ),
    ShellRoute(
      routes: [
        // GoRoute(path: '/default', builder: (context, state) => videoWidet()),
        GoRoute(
          path: '/folderContent',
          builder: (context, state) {
            Map path = state.extra as Map;
            // return FolderContentsPage(path: path['path']);
            return FolderContentsPage(
              path: state.uri.queryParameters['path'] ?? 'None',
              parentFolder: state.uri.queryParameters['folder']!,
            );
          },
        ),
        GoRoute(
          path: '/',
          builder: (context, state) => MyHomePage(title: 'File Uploader'),
        ),
        GoRoute(path: '/share', builder: (context, state) => Shared_page()),
        GoRoute(path: '/folder', builder: (context, state) => Files_widget()),
        GoRoute(path: '/add', builder: (context, state) => Add_widget()),
      ],
      //! Mother scaffold
      builder: (context, state, child) => Scaffold(
        appBar: AppBar(
          title: TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        drawer: Drawer(),
        // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        // floatingActionButton: CustomFloatingNavigationBar(),
        bottomNavigationBar: Re_Navigator(),

        body: SafeArea(
          //! Body
          child: Stack(
            children: [
              //todo: ==| This Bear The Child Route |====
              Positioned(child: child),
              // todo: ==| This Bear The Floating Widget |===
              // Align(
              //   alignment: AlignmentGeometry.xy(0.0, 0.9),
              //   child: CustomFloatingNavigationBar(),
              // ),
              //?>[!ATTENTION]: NOT IN USE AT THE MOMENT
              //TODO: ### THIS BEAR THE BLUR EFFECT ###
              Consumer(
                builder: (context, ref, child) {
                  var should_i = ref.watch(should_i_activate_blure);
                  return should_i
                      ? Positioned.fill(child: BlurEffect())
                      : SizedBox.shrink();
                },
              ),
              // Positioned.fill(child: BlurEffect()),
            ],
          ),
        ),
      ),
    ),
  ],
);

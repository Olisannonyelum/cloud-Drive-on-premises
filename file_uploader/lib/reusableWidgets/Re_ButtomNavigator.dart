import 'package:flutter/material.dart';
import 'package:riverpod/legacy.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class ReButtomNavigator extends StatelessWidget {
  const ReButtomNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Theme.of(context).colorScheme.onSecondary,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 20,
        children: [
          Expanded(
            child: FloatingActionButton(
              heroTag: 'home',
              onPressed: () {
                context.pushReplacement('/');
              },
              child: FaIcon(FontAwesomeIcons.house),
            ),
          ),
          Expanded(
            child: FloatingActionButton(
              heroTag: 'share',
              onPressed: () {
                context.pushReplacement('/share');
              },
              child: FaIcon(FontAwesomeIcons.share),
            ),
          ),
          Expanded(
            child: FloatingActionButton(
              heroTag: 'folder',
              onPressed: () {
                context.pushReplacement('/folder');
              },
              child: FaIcon(FontAwesomeIcons.folder),
            ),
          ),
          Expanded(
            child: FloatingActionButton(
              heroTag: 'add',
              onPressed: () {
                context.push('/testing');
              },
              child: FaIcon(FontAwesomeIcons.add),
            ),
          ),
        ],
      ),
    );
  }
}

class Re_Navigator extends StatefulWidget {
  const Re_Navigator({super.key});

  @override
  State<Re_Navigator> createState() => _Re_NavigatorState();
}

class _Re_NavigatorState extends State<Re_Navigator> {
  int selected = 0;
  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selected,
      onDestinationSelected: (value) {
        setState(() {
          selected = value;
          switch (value) {
            case 0:
              context.go('/');
              break;
            case 1:
              context.go('/share');
            case 2:
              context.go('/folder');
            default:
          }
          // if (value == 0) {
          //   context.push('/');
          // }
        });
      },
      destinations: [
        NavigationDestination(
          icon: FaIcon(FontAwesomeIcons.house),
          label: 'HOME',
        ),
        NavigationDestination(
          icon: FaIcon(FontAwesomeIcons.share),
          label: 'SHARE',
        ),
        NavigationDestination(
          icon: FaIcon(FontAwesomeIcons.folder),
          label: 'FOLDERS',
        ),
      ],
    );
  }
}


/*
Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                FloatingActionButton(
                  heroTag: 'home',
                  onPressed: () {
                    context.pushReplacement('/');
                  },
                  child: FaIcon(FontAwesomeIcons.house),
                ),
                FloatingActionButton(
                  heroTag: 'share',
                  onPressed: () {
                    context.pushReplacement('/share');
                  },
                  child: FaIcon(FontAwesomeIcons.share),
                ),
                FloatingActionButton(
                  heroTag: 'folder',
                  onPressed: () {
                    context.pushReplacement('/folder');
                  },
                  child: FaIcon(FontAwesomeIcons.folder),
                ),
                FloatingActionButton(
                  heroTag: 'add',
                  onPressed: () {
                    context.pushReplacement('/add');
                    //todo a provider to activate the blur
                    var change = ref
                        .read(should_i_activate_blure.notifier)
                        .state;
                    ref.read(should_i_activate_blure.notifier).state = !change;
                  },
                  child: FaIcon(FontAwesomeIcons.add),
                ),
              ],
            ),
 */
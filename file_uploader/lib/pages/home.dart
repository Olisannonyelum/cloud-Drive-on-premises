import 'package:file_uploader/providers/Floating_navigation_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:riverpod/legacy.dart';

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    double previous = 0;
    // var notifer = ref.read(floating_navigation_listener_doShow.notifier);
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        double current = notification.metrics.pixels;
        if (current > previous) {
          print('Scrolling Down');
          ref.read(floating_navigation_listener_doShow.notifier).state = false;
        } else if (previous > current) {
          print('Scrolling Up');
          ref.read(floating_navigation_listener_doShow.notifier).state = true;
          // previous = 0;
        }
        previous = current;
        // print('Listing ${notification.metrics.pixels}');

        return false;
      },
      child: CustomScrollView(
        slivers: [
          ...List.generate(
            10,
            (index) => SliverMainAxisGroup(
              slivers: [
                SliverPersistentHeader(
                  pinned: true,
                  floating: true,
                  delegate: StickyDate(stickyValue: 'May $index, 2000'),
                ),
                SliverList.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) => ListTile(
                    leading: FaIcon(FontAwesomeIcons.folderOpen, size: 30),
                    title: Text('File Number: ${index}'),
                  ),
                  // separatorBuilder: (context, index) => Divider(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StickyDate extends SliverPersistentHeaderDelegate {
  final String stickyValue;
  StickyDate({required String this.stickyValue});

  @override
  // TODO: implement maxExtent
  double get maxExtent => 50;
  @override
  // TODO: implement minExtent
  double get minExtent => 50;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).colorScheme.secondary,
      child: Text('$stickyValue', style: TextStyle(fontSize: 40)),
    );
  }

  @override
  bool shouldRebuild(covariant StickyDate oldDelegate) {
    return oldDelegate.stickyValue != stickyValue;
  }
}

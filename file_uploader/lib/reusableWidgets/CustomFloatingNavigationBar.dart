import 'package:file_uploader/pages/blureEffect.dart';
import 'package:file_uploader/providers/ActivateBlur.dart';
import 'package:file_uploader/providers/Floating_navigation_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomFloatingNavigationBar extends ConsumerStatefulWidget {
  const CustomFloatingNavigationBar({super.key});

  @override
  ConsumerState<CustomFloatingNavigationBar> createState() =>
      _CustomFloatingNavigationBarState();
}

class _CustomFloatingNavigationBarState
    extends ConsumerState<CustomFloatingNavigationBar> {
  @override
  Widget build(BuildContext context) {
    var dontChange = this.ref.watch(floating_navigation_listener_doShow);
    return AnimatedSwitcher(
      duration: Duration(milliseconds: 500),
      transitionBuilder: (child, animation) {
        var offsetAnimate = Tween<Offset>(
          begin: Offset(0, 1.0),
          end: Offset.zero,
        ).animate(animation);
        return SlideTransition(position: offsetAnimate, child: child);
      },
      //! The Switching Logic
      child: !dontChange
          ? SizedBox.shrink()
          : Row(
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
    );
  }
}

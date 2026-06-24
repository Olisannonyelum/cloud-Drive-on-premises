import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Rfloatingactionbutton extends StatelessWidget {
  String? heroTag = 'default';
  late Widget child;
  late Function() onPressed;
  Rfloatingactionbutton({required this.onPressed, required this.child, this.heroTag});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      // heroTag: 'None',
      onPressed: onPressed,
      elevation: 0,
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      child: child,
    );
  }
}

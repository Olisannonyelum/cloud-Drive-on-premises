import 'dart:math';
import 'dart:ui';

import 'package:file_uploader/providers/ActivateBlur.dart';
import 'package:file_uploader/reusableWidgets/RfloatingActionButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:go_router/go_router.dart';

class BlurEffect extends ConsumerStatefulWidget {
  const BlurEffect({super.key});

  @override
  ConsumerState<BlurEffect> createState() => _BlurEffectState();
}

class _BlurEffectState extends ConsumerState<BlurEffect> {
  double end = 0;

  @override
  void initState() {
    // WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) => this.setState(() {
        this.end = 1;
      }),
    );
  }

  Future<void> disableBlur() async {
    Future.delayed(Duration(seconds: 1), () {
      var change = ref.read(should_i_activate_blure.notifier).state;
      ref.read(should_i_activate_blure.notifier).state = !change;
    });
  }

  @override
  Widget build(BuildContext context) {
    // var _animate = Tween(begin: 0.0, end: end);
    // print('object ${_animate.end}');
    return Scaffold(
      backgroundColor: Colors.transparent,
      // // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: HeroMode(
        enabled: false,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
          child: Container(
            alignment:AlignmentGeometry.xy(0.06, 0.98),
            padding: const EdgeInsets.all(24.0),
            child: TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 500),
              tween: Tween(begin: 0.0, end: end),
              builder: (context, value, child) {
                //>[! Flow]
                return Flow(
                  delegate: BottomRightRadialFlowDelegate(value: value),
                  children: [
                    Rfloatingactionbutton(
                      onPressed: () {
                        var change = ref
                            .read(should_i_activate_blure.notifier)
                            .state;
                        ref.read(should_i_activate_blure.notifier).state =
                            !change;
                      },
                      child: Icon(FontAwesomeIcons.folderOpen),
                    ),
                    Rfloatingactionbutton(
                      onPressed: () {
                        context.push('/testing');
                        print('going up');
                        this.disableBlur();
                      },
                      child: Icon(FontAwesomeIcons.upload),
                    ),
                    Rfloatingactionbutton(
                      onPressed: () {},
                      child: Icon(FontAwesomeIcons.file),
                    ),
                    Rfloatingactionbutton(
                      onPressed: () {
                        setState(() {
                          end = end == 0 ? 1.0 : 0.0;
                        });
                      },
                      child: Icon(Icons.image),
                    ),
                    Rfloatingactionbutton(
                      onPressed: () {
                        setState(() {
                          end = end == 0 ? 1.0 : 0.0;
                        });
                        Future.delayed(Duration(milliseconds: 600), () {
                          var change = ref
                              .read(should_i_activate_blure.notifier)
                              .state;
                          ref.read(should_i_activate_blure.notifier).state =
                              !change;
                        });
                      },
                      child: Icon(FontAwesomeIcons.xmark),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class BottomRightRadialFlowDelegate extends FlowDelegate {
  final double value;

  BottomRightRadialFlowDelegate({required this.value});

  @override
  Size getSize(BoxConstraints constraints) {
    return const Size(240, 240);
  }

  @override
  void paintChildren(FlowPaintingContext context) {
    final baseIndex = context.childCount - 1;
    final baseSize = context.getChildSize(baseIndex)!;
    final baseX = context.size.width - baseSize.width;
    final baseY = context.size.height - baseSize.height;

    // base button remains at bottom-right
    context.paintChild(
      baseIndex,
      transform: Matrix4.translationValues(baseX, baseY, 0),
    );

    if (baseIndex <= 0) return;

    final maxRadius = 130.0;
    final count = baseIndex;
    final angleStep = 90.0 / (count - 1).clamp(1, double.infinity);

    for (int i = 0; i < baseIndex; i++) {
      final angle = (180 + angleStep * i) * (pi / 180);
      final radius = maxRadius * value;
      final dx = cos(angle) * radius;
      final dy = sin(angle) * radius;

      context.paintChild(
        i,
        transform: Matrix4.translationValues(baseX + dx, baseY + dy, 0),
      );
    }
  }

  @override
  bool shouldRepaint(covariant BottomRightRadialFlowDelegate oldDelegate) {
    return oldDelegate.value != value;
  }
}





// // class MyFlowDelegate extends FlowDelegate {
// //   final double value;
// //   MyFlowDelegate({required this.value});
// //   @override
// //   Size getSize(BoxConstraints constraints) {
// //     return const Size(270, 270);
// //   }

// //   @override
// //   void paintChildren(FlowPaintingContext context) {
// //     final baseIndex = context.childCount - 1;
// //     final baseHeight = context.getChildSize(baseIndex)!.height;
// //     final baseY = context.size.height - baseHeight;

// //     for (int i = 0; i < context.childCount; i++) {
// //       final childIndex = context.childCount - 1 - i;
// //       final offset =
// //           (context.getChildSize(childIndex)!.height + 12) * i * value;
// //       final dx = offset;
// //       final dy = -offset;
// //       context.paintChild(
// //         childIndex,
// //         transform: Matrix4.translationValues(dx, baseY + dy, 0),
// //       );
// //     }
// //   }

// //   @override
// //   bool shouldRepaint(covariant MyFlowDelegate oldDelegate) {
// //     return oldDelegate.value != value;
// //   }
// // }

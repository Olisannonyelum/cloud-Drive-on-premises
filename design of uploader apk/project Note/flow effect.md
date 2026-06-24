
What you're drawing is not really a normal Flutter `Flow` widget use case. It looks more like a **radial expanding FAB menu** where:

- The main FAB sits near the bottom navigation.
    
- When tapped, secondary buttons animate outward.
    
- The buttons appear on an arc (roughly 90°–120°).
    
- The menu grows upward so it doesn't cover the bottom navigation.
    

The easiest implementation is usually:

```text
Stack
 ├─ Page Content
 ├─ BottomNavigationBar
 └─ Radial Menu Overlay
      ├─ Main FAB
      ├─ Upload FAB
      ├─ Camera FAB
      └─ Other FABs
```

---

## Option 1: Use Flutter's Flow Widget

`Flow` is actually designed for this kind of thing.

### Custom FlowDelegate

```dart
class RadialFlowDelegate extends FlowDelegate {
  final Animation<double> animation;

  RadialFlowDelegate(this.animation)
      : super(repaint: animation);

  @override
  void paintChildren(FlowPaintingContext context) {
    final radius = 120 * animation.value;

    final angleStep = 45.0;

    for (int i = 0; i < context.childCount; i++) {
      final angle =
          (angleStep * i - 90) * (3.1415926535 / 180);

      final dx = radius * cos(angle);
      final dy = radius * sin(angle);

      context.paintChild(
        i,
        transform: Matrix4.translationValues(
          dx,
          dy,
          0,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant FlowDelegate oldDelegate) {
    return true;
  }
}
```

---

### Using it

```dart
Flow(
  delegate: RadialFlowDelegate(_controller),
  children: [
    miniFab(Icons.upload),
    miniFab(Icons.camera),
    miniFab(Icons.folder),
  ],
)
```

With:

```dart
_controller.forward();
```

the buttons spread out.

---

## Option 2: Position Buttons Manually (Recommended)

For your exact sketch, `Stack + AnimatedPositioned` is actually simpler.

```dart
Stack(
  alignment: Alignment.bottomRight,
  children: [

    FloatingActionButton(
      onPressed: toggleMenu,
      child: const Icon(Icons.add),
    ),

    AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      bottom: isOpen ? 140 : 20,
      right: isOpen ? 20 : 20,
      child: miniFab(Icons.arrow_upward),
    ),

    AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      bottom: isOpen ? 100 : 20,
      right: isOpen ? 120 : 20,
      child: miniFab(Icons.folder),
    ),

    AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      bottom: isOpen ? 20 : 20,
      right: isOpen ? 160 : 20,
      child: miniFab(Icons.camera_alt),
    ),
  ],
)
```

This gives you almost exactly the shape in your mockup:

```text
        Upload
           ●

    Folder

 ●

             Main FAB
```

---

## Option 3: Calculate Arc Positions (Closest to Your Design)

For a smooth circular fan-out:

```dart
Offset getOffset(
  int index,
  int total,
  double radius,
) {
  final startAngle = -90.0;
  final sweep = 120.0;

  final angle =
      (startAngle +
              (sweep / (total - 1)) * index) *
          pi /
          180;

  return Offset(
    radius * cos(angle),
    radius * sin(angle),
  );
}
```

Then inside `FlowDelegate`:

```dart
for (int i = 0; i < context.childCount; i++) {
  final offset =
      getOffset(i, context.childCount, radius);

  context.paintChild(
    i,
    transform: Matrix4.translationValues(
      offset.dx,
      offset.dy,
      0,
    ),
  );
}
```

Result:

```text
        ●

   ●

●

      MAIN
```

which closely matches the sketch.

---

For your design specifically, I'd choose **Stack + AnimatedPositioned** if the number of menu items is fixed (3–5 buttons), because it's much easier to control the exact locations shown in the mockup. Use **Flow** only if the number of action buttons changes dynamically and you want Flutter to calculate the positions automatically.
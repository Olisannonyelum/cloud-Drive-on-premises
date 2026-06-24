The heroMode is present to disable the error that arises as shown below

```sh
══╡ EXCEPTION CAUGHT BY SCHEDULER LIBRARY ╞═════════════════════════════════════════════════════════
The following assertion was thrown during a scheduler callback:
There are multiple heroes that share the same tag within a subtree.
Within each subtree for which heroes are to be animated (i.e. a PageRoute subtree), each Hero must
have a unique non-null tag.
In this case, multiple heroes had the following tag: <default FloatingActionButton tag>
├# Here is the subtree for one of the offending heroes: Hero

When the exception was thrown, this was the stack:
...
```

----
### Reason For this error


**The Problem:**
When we navigate to `/testing`, Flutter tries to animate between pages. but our `CustomFloatingNavigationBar` has **multiple FloatingActionButtons without unique Hero tags**. Since they all use the default tag, Flutter sees duplicate heroes in the animation, causing the error.

**Why it happens:**
- The `/testing` route is **outside** the ShellRoute, so navigating to it creates a page transition
- Flutter's hero animation tries to animate all FloatingActionButtons, but they share the same default tag
- This violates Flutter's rule: each hero in a page transition must have a unique tag

**Solutions:**

**Option 1 (Recommended): Add unique tags to each FloatingActionButton**

Edit `Floating_navigation_bar.dart` and give each button a unique tag:

```dart
FloatingActionButton(
  heroTag: 'home_fab',  // Add this
  onPressed: () { context.pushReplacement('/'); },
  child: FaIcon(FontAwesomeIcons.house),
),
FloatingActionButton(
  heroTag: 'share_fab',  // Add this
  onPressed: () { context.pushReplacement('/share'); },
  child: FaIcon(FontAwesomeIcons.share),
),
// ...and so on for each button
```

**Option 2: Include `/testing` in the ShellRoute**
Move it into the shell so it uses the same scaffold and navigation bar (if that's the desired UX).

**Option 3: ==Disable hero animation for the test route==**
Use `pageBuilder` instead of `builder` in your GoRoute.

Using Option 3, i disable the hero animation


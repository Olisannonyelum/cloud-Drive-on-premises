

I'll mark the final todo as completed, then explain cause and fixes.Optimized tool selection

Created 4 todos

Cause: Android wrote stack traces because your app was blocked/hung on the main (UI) isolate — the OS signal-handler ("Signal Catcher") reacted (signal 3) and dumped thread stacks to tombstoned. Common triggers in your code:
- Synchronous file I/O on the UI isolate (e.g. `listSync()` / `lengthSync()` in folder scanning). That blocks Flutter's event loop.
- A tight infinite loop in your queue worker when the queue is empty (the `while(true){ ... }` in `QueueListener()` without an `await`/sleep when empty), which can burn CPU and starve the UI.
- Any heavy CPU or long-running synchronous work executed on the UI isolate (including recursive folder size calculation).

Why that leads to the log you saw:
- Android's runtime detects unresponsive apps or receives a signal and the native "Signal Catcher" thread writes stack traces for debugging (the "Wrote stack traces to tombstoned" message). This is not a normal Flutter error message — it's the OS dumping state because the app is blocking or hit a serious native condition.

How to fix (do not modify code now — steps to apply)
1. Remove synchronous file ops from the UI isolate:
   - Replace `listSync()` / `lengthSync()` with asynchronous APIs (`await for (var e in dir.list())` and `await file.length()`), or run heavy file work inside an isolate (`compute` or a dedicated `Isolate.spawn`).
   - If you call `FolderDetails.fromDirectory(...)` synchronously, change it to an async method and `await` it (or compute it off-isolate).

2. Stop the busy loop in `QueueListener()`:
   - When the queue is empty, `await Future.delayed(...)` for a small interval (e.g., 100–200 ms) to yield the event loop and avoid CPU spin.
   - Example (not applied to your files): add a delay branch when `UploadQueue.isEmpty`.

3. Ensure queued work executes asynchronously:
   - In the queue loop call the worker, e.g. `await UploadFile(files: request.files!)` (so uploads actually run).
   - Make sure `UploadFile` uses non-blocking I/O for network or file operations and yields often (no long synchronous loops).

4. For large or recursive folder scans, prefer isolates:
   - Use `compute()` or spawn an `Isolate` to compute folder size or collect file lists, then return the result to the UI isolate.

5. Reproduce and verify logs:
   - Run the app and reproduce the action (e.g., pick a large folder and trigger upload).
   - Capture device logs to confirm the fix:
     ```
     flutter run
     flutter logs
     ```
     or with adb:
     ```
     adb logcat | grep tombstoned
     adb logcat -s Flutter ActivityManager SignalCatch
     ```

Quick checklist (apply in this order)
- Convert any `*Sync()` file calls off the UI thread.
- Make `FolderDetails.fromDirectory` async or run it in an isolate, and `await` it where used.
- Add a short `await Future.delayed(...)` in `QueueListener()` when the queue is empty.
- Call `UploadFile` from the queue loop so queued requests are processed (and that method must be non-blocking).

If you want, I can:
- Suggest exact code snippets for each fix (async `fromDirectory`, queue loop with sleep, isolate sample), or
- Prepare patches and run quick static checks/tests for you.

Which would you like next?Quick checklist (apply in this order)
- Convert any `*Sync()` file calls off the UI thread.
- Make `FolderDetails.fromDirectory` async or run it in an isolate, and `await` it where used.
- Add a short `await Future.delayed(...)` in `QueueListener()` when the queue is empty.
- Call `UploadFile` from the queue loop so queued requests are processed (and that method must be non-blocking).

If you want, I can:
- Suggest exact code snippets for each fix (async `fromDirectory`, queue loop with sleep, isolate sample), or
- Prepare patches and run quick static checks/tests for you.

Which would you like next?
each time a click the floating app notifier the method will run in the StateNotifier,

![[Pasted image 20260604181306.png]]

So each click will create an instance of the function `Upload()` an given that base on if UploadFile or UploadFolder will run, but will cause the state to of  the notifier to change which will eventually case the UI build that depend on the state of this State_Notifer to misbehave, do to multiple function instance are feeding a single state with data.

---
The best way is to create a Queue system that grant each function a chance to have a session with the state

---
given that each click of the floatingaction button will fire up the different instance of the method Upload, which in return cause each instance of this method to alter the state of the StateNotifer which will cause a build behaviour to the UI that depend on it. to the idea is to have a queue system where each click on the FloationAcitonButton will be queue casing each instance of the Upload Method to take a turn to alter the State of the StateNotifier.

```txt
in this my code where i try to implenet a queue Uploading system i got this error message below why is that so ?

'I/e.file_uploader( 8241): Thread[6,tid=8250,WaitingInMainSignalCatcherLoop,Thread*=0x7e0a340dd630,peer=0x13200200,"Signal Catcher"]: reacting to signal 3  
I/e.file_uploader( 8241):  
I/e.file_uploader( 8241): Wrote stack traces to tombstoned'
```


```dart
Stream<void> QueueListener() async* {
  while (true) {
    if (UploadQueue.isNotEmpty) {
      final request = UploadQueue.removeFirst();
      // process files if present
      if (request.files != null && request.files!.isNotEmpty) {
        await UploadFile(files: request.files!);
      } else if (request.dir != null) {
        await UploadFolder(dir: request.dir!);
      }
      print('Processed queue request: ${request.pregress}');
    } else {
      // avoid tight loop when queue is empty
      await Future.delayed(Duration(milliseconds: 200));
    }
  }
}
```

correcte
```dart
Stream<void> QueueListener() async* {
  while (true) {
    if (UploadQueue.isNotEmpty) {
      final request = UploadQueue.removeFirst();
      print('Processing queue request: ${request.pregress}');
      
      // Process the request based on media type
      try {
        if (request.files != null && request.files!.isNotEmpty) {
          // Actually upload the files
          await UploadFile(files: request.files!);
          print('File upload completed for request: ${request.pregress}');
        } else if (request.dir != null) {
          // Handle folder upload
          await UploadFolder(dir: request.dir!);
          print('Folder upload completed for request: ${request.pregress}');
        }
      } catch (e) {
        print('Error processing queue request: $e');
      }
    } else {
      // Important: avoid busy loop by yielding control back to event loop
      // This prevents the app from becoming unresponsive
      await Future.delayed(Duration(milliseconds: 200));
    }
  }
}
```
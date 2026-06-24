![[https___github.com_miguelpruivo_flutter_file_picker_blob_master_example_screenshots_example_android 1.gif|271]]

![[https___github.com_miguelpruivo_flutter_file_picker_blob_master_example_screenshots_example_ios.gif]]

![[https___github.com_miguelpruivo_flutter_file_picker_blob_master_example_screenshots_example_macos.gif]]


![[https___github.com_miguelpruivo_flutter_file_picker_blob_master_example_screenshots_example_linux.gif]]

![[https___github.com_miguelpruivo_flutter_file_picker_blob_master_example_screenshots_example_windows.gif]]


# Flutter `file_picker` Package — Detailed Notes

The `file_picker` package is a cross-platform Flutter plugin that allows users to browse and select files or directories from their device storage.

It is the most commonly used package when you need users to upload documents, images, videos, PDFs, ZIP files, spreadsheets, and other files.

---

# 1. Installation

Add the dependency:

```yaml
dependencies:
  file_picker: ^11.0.2
```

Install:

```bash
flutter pub get
```

Import:

```dart
import 'package:file_picker/file_picker.dart';
```

---

# 2. Main Architecture

The package revolves around three important classes:

## FilePicker

Main entry point.

```dart
FilePicker.platform
```

Used to perform operations such as:

```dart
FilePicker.platform.pickFiles()
```

```dart
FilePicker.platform.getDirectoryPath()
```

```dart
FilePicker.platform.clearTemporaryFiles()
```

---

## FilePickerResult

Returned when file selection succeeds.

```dart
FilePickerResult? result =
    await FilePicker.platform.pickFiles();
```

 
Contains all selected files.

```dart
result.files
// result.files a list of type PlatformFile List<PlatformFile> 
```
- result.files will return a list of type `PlatformFile` `{dart}List<PlatformFile>`
---

## PlatformFile

Represents an individual selected file.

```dart
PlatformFile file = result.files.first;
```

Contains metadata such as:

```dart
file.name
file.path
file.size
file.bytes
file.extension
```

---

# 3. Picking a Single File

```dart
FilePickerResult? result =
    await FilePicker.platform.pickFiles();

if (result != null) {

  PlatformFile file = result.files.first;

  print(file.name);
}
```

---

# 4. Picking Multiple Files

```dart
FilePickerResult? result =
    await FilePicker.platform.pickFiles(
      allowMultiple: true,
    );

if (result != null) {

  for (PlatformFile file in result.files) {
    print(file.name);
  }
}
```

---

# 5. Understanding `PlatformFile`

Suppose the user selects:

```text
report.pdf
```

Then:

```dart
PlatformFile file = result.files.first;
```

Properties:

|Property|Description|
|---|---|
|name|File name|
|path|Full path|
|size|Size in bytes|
|bytes|File content in memory|
|extension|File extension|
|identifier|Platform-specific ID|

Example:

```dart
print(file.name);
```

Output:

```text
report.pdf
```

---

# 6. Picking Specific File Types

## Images

```dart
await FilePicker.platform.pickFiles(
  type: FileType.image,
);
```

---

## Videos

```dart
await FilePicker.platform.pickFiles(
  type: FileType.video,
);
```

---

## Audio

```dart
await FilePicker.platform.pickFiles(
  type: FileType.audio,
);
```

---

## Media

```dart
await FilePicker.platform.pickFiles(
  type: FileType.media,
);
```

Images and videos together.

---

## Any File

```dart
await FilePicker.platform.pickFiles(
  type: FileType.any,
);
```

---

# 7. Custom Extensions

Example: only PDF files.

```dart
await FilePicker.platform.pickFiles(
  type: FileType.custom,
  allowedExtensions: ['pdf'],
);
```

Multiple extensions:

```dart
await FilePicker.platform.pickFiles(
  type: FileType.custom,
  allowedExtensions: [
    'pdf',
    'doc',
    'docx',
  ],
);
```

---

# 8. FileType Enum

Common values:

```dart
FileType.any
FileType.image
FileType.video
FileType.audio
FileType.media
FileType.custom
```

Example:

```dart
type: FileType.image
```

---

# 9. Reading File Content Into Memory

Useful for uploads.

```dart
FilePickerResult? result =
    await FilePicker.platform.pickFiles(
      withData: true,
    );
```

```dart
Uint8List? bytes =
    result?.files.first.bytes;
```

---

## Why Use `withData`

Without it:

```dart
file.bytes
```

returns:

```dart
null
```

With it:

```dart
file.bytes
```

contains actual file data.

---

# 10. Using the File Path

Mobile/Desktop:

```dart
String? path =
    result.files.first.path;
```

Example:

```dart
File file = File(path!);
```

Requires:

```dart
import 'dart:io';
```

---

# 11. Uploading to Django

Typical flow:

```text
User picks file
      ↓
PlatformFile
      ↓
File(path)
      ↓
MultipartFile
      ↓
Dio
      ↓
Django API
```

Example:

```dart
MultipartFile multipart =
    await MultipartFile.fromFile(
      file.path!,
    );
```

---

# 12. Picking Directories

Select a folder instead of a file.

```dart
String? folder =
    await FilePicker.platform
        .getDirectoryPath();
```

Example output:

```text
/storage/emulated/0/Documents
```

---

# 13. Saving Files

Some platforms allow save dialogs.

```dart
String? path =
    await FilePicker.platform.saveFile(
      dialogTitle: 'Save Report',
      fileName: 'report.pdf',
    );
```

Output:

```text
/storage/emulated/0/report.pdf
```

---

# 14. Compression Support

```dart
await FilePicker.platform.pickFiles(
  type: FileType.custom,
  allowedExtensions: ['zip'],
);
```

Useful for:

- ZIP uploads
    
- Backup imports
    
- Data migration
    

---

# 15. Temporary Files

Some platforms create temporary copies.

Clean them:

```dart
await FilePicker.platform.clearTemporaryFiles();
```

Usually used after upload completes.

---

# 16. User Cancels Selection

Always handle cancellation.

```dart
FilePickerResult? result =
    await FilePicker.platform.pickFiles();

if (result == null) {
  print("Cancelled");
}
```

---

# 17. Memory Considerations

Avoid:

```dart
withData: true
```

for very large files.

Bad:

```dart
2 GB video
```

because the entire file is loaded into RAM.

Instead:

```dart
withData: false
```

and use:

```dart
file.path
```

---

# 18. Platform Differences

## Android

Returns actual file paths.

```dart
file.path
```

works.

---

## iOS

Usually returns accessible file URLs.

```dart
file.path
```

works.

---

## Windows

Uses native Windows file dialog.

---

## Linux

Uses native Linux picker.

---

## macOS

Uses Finder dialog.

---

## Web

Special case:

```dart
file.path == null
```

for security reasons.

Use:

```dart
file.bytes
```

instead.

Example:

```dart
Uint8List data =
    file.bytes!;
```

---

# 19. Common Real-World Use Cases

### Profile Photo Upload

```dart
FileType.image
```

---

### Upload Assignment PDF

```dart
allowedExtensions: ['pdf']
```

---

### Upload Excel Sheet

```dart
allowedExtensions: [
  'xls',
  'xlsx'
]
```

---

### Upload Multiple Documents

```dart
allowMultiple: true
```

---

### Import Application Backup

```dart
allowedExtensions: ['zip']
```

---

# 20. Example Service Class

A common pattern is to isolate file picking logic:

```dart
class FilePickerService {

  Future<PlatformFile?> pickPdf() async {

    final result =
        await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['pdf'],
        );

    if (result == null) {
      return null;
    }

    return result.files.first;
  }
}
```

Usage:

```dart
final service = FilePickerService();

PlatformFile? pdf =
    await service.pickPdf();

if (pdf != null) {
  print(pdf.name);
}
```

---

# Summary

The most important APIs are:

```dart
FilePicker.platform.pickFiles()
```

Select files.

```dart
FilePicker.platform.getDirectoryPath()
```

Select folders.

```dart
FilePicker.platform.saveFile()
```

Save dialog.

```dart
FilePickerResult
```

Contains selected files.

```dart
PlatformFile
```

Represents a selected file.

```dart
allowMultiple
```

Enable multi-selection.

```dart
allowedExtensions
```

Restrict file types.

```dart
withData
```

Load file bytes into memory.

```dart
file.path
```

Access the file through the filesystem.

```dart
file.bytes
```

Access file contents directly in memory.

For your Flutter + Django projects, the most common workflow is: pick a file using `file_picker`, convert it to a `MultipartFile` with `dio`, and send it to your Django upload endpoint.
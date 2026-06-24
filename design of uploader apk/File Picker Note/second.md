
|API|Android|iOS|Linux|macOS|Windows|Web|
|---|---|---|---|---|---|---|
|`clearTemporaryFiles()`|✅|✅|❌|❌|❌|❌|
|`getDirectoryPath()`|✅|✅|✅|✅|✅|❌|
|`pickFileAndDirectoryPaths()`|❌|❌|❌|✅|❌|❌|
|`pickFiles()`|✅|✅|✅|✅|✅|✅|
|`saveFile()`|✅|✅|✅|✅|✅|✅|

## Documentation

## Usage

Quick simple usage example:

#### Single file

```dart
FilePickerResult? result = await FilePicker.pickFiles();

if (result != null) {
  File file = File(result.files.single.path!);
} else {
  // User canceled the picker
}
```

#### Multiple files

```dart
FilePickerResult? result = await FilePicker.pickFiles(allowMultiple: true);

if (result != null) {
  List<File> files = result.paths.map((path) => File(path!)).toList();
} else {
  // User canceled the picker
}
```

#### Multiple files with extension filter

```dart
FilePickerResult? result = await FilePicker.pickFiles(
  allowMultiple: true,
  type: FileType.custom,
  allowedExtensions: ['jpg', 'pdf', 'doc'],
);
```

#### Pick a directory

```dart
String? selectedDirectory = await FilePicker.getDirectoryPath();

if (selectedDirectory == null) {
  // User canceled the picker
}
```

#### Save-file / save-as dialog

```dart
String? outputFile = await FilePicker.saveFile(
  dialogTitle: 'Please select an output file:',
  fileName: 'output-file.pdf',
);

if (outputFile == null) {
  // User canceled the picker
}
```

### Load result and file details [](https://pub.dev/packages/file_picker#load-result-and-file-details)

```dart
FilePickerResult? result = await FilePicker.pickFiles();

if (result != null) {
  PlatformFile file = result.files.first;

  print(file.name);
  print(file.bytes);
  print(file.size);
  print(file.extension);
  print(file.path);
} else {
  // User canceled the picker
}
```

### Retrieve all files as XFiles or individually [](https://pub.dev/packages/file_picker#retrieve-all-files-as-xfiles-or-individually)

```dart
FilePickerResult? result = await FilePicker.pickFiles();

if (result != null) {
  // All files
  List<XFile> xFiles = result.xFiles;

  // Individually
  XFile xFile = result.files.first.xFile;
} else {
  // User canceled the picker
}
```

#### Pick and upload a file to Firebase Storage with Flutter Web

```dart
FilePickerResult? result = await FilePicker.pickFiles();

if (result != null) {
  Uint8List fileBytes = result.files.first.bytes;
  String fileName = result.files.first.name;
  
  // Upload file
  await FirebaseStorage.instance.ref('uploads/$fileName').putData(fileBytes);
}
```

For full usage details refer to the **[Wiki](https://github.com/miguelpruivo/flutter_file_picker/wiki)** above.

## Example App [](https://pub.dev/packages/file_picker#example-app)

#### Android

![DemoAndroid](https://external-images.pub.dev/IEXbY49nZ27gUAOVluz3q%2BCsqL1QybGLn%2BVaqXYIPRU%3D/1780272000000/https%3A%2F%2Fgithub.com%2Fmiguelpruivo%2Fflutter_file_picker%2Fblob%2Fmaster%2Fexample%2Fscreenshots%2Fexample_android.gif%3Fraw%3Dtrue)

#### iOS

![DemoMultiFilters](https://external-images.pub.dev/I5fjaj%2Be8QL%2FxYvwIJqGsjkvwp89yJXmt%2F0b8tLN%2Fro%3D/1780272000000/https%3A%2F%2Fgithub.com%2Fmiguelpruivo%2Fflutter_file_picker%2Fblob%2Fmaster%2Fexample%2Fscreenshots%2Fexample_ios.gif%3Fraw%3Dtrue)

#### macOS

![DemoMacOS](https://external-images.pub.dev/JcUjysqFu76LvHIhWS4bfyQdFSbh%2FWpKHEd7aP22Nv0%3D/1780272000000/https%3A%2F%2Fgithub.com%2Fmiguelpruivo%2Fflutter_file_picker%2Fblob%2Fmaster%2Fexample%2Fscreenshots%2Fexample_macos.gif%3Fraw%3Dtrue)

#### Linux

![DemoLinux](https://external-images.pub.dev/3sx0Dd4QRBqVZO9XjhtDuKNcqjroFNnylz%2BK7aVx1mM%3D/1780272000000/https%3A%2F%2Fgithub.com%2Fmiguelpruivo%2Fflutter_file_picker%2Fblob%2Fmaster%2Fexample%2Fscreenshots%2Fexample_linux.gif%3Fraw%3Dtrue)

#### Windows

![DemoWindows](https://external-images.pub.dev/dRn02M%2BAqY1Qd7EhJpjDGKPEACXKIXGkPDiDH0RQ5Ro%3D/1780272000000/https%3A%2F%2Fgithub.com%2Fmiguelpruivo%2Fflutter_file_picker%2Fblob%2Fmaster%2Fexample%2Fscreenshots%2Fexample_windows.gif%3Fraw%3Dtrue)

## Getting Started [](https://pub.dev/packages/file_picker#getting-started)

For help getting started with Flutter, view our online [documentation](https://flutter.dev/).

For help on editing plugin code, view the [documentation](https://flutter.dev/platform-plugins/#edit-code).

[

4.91k

likes

140

points

2.58M

downloads



](https://pub.dev/packages/file_picker/score)

### Documentation

[API reference](https://pub.dev/documentation/file_picker/latest/)  

### Publisher

[![verified publisher](https://pub.dev/static/hash-ejved1hf/img/material-icon-verified.svg "Published by a pub.dev verified publisher")miguelruivo.com](https://pub.dev/publishers/miguelruivo.com)

### Weekly Downloads

2025.07.05 - 2026.05.30

### Metadata

A package that allows you to use a native file explorer to pick single or multiple absolute file paths, with extension filtering support.

[Homepage](https://github.com/miguelpruivo/plugins_flutter_file_picker)  
[Repository (GitHub)](https://github.com/miguelpruivo/flutter_file_picker)  
[View/report issues](https://github.com/miguelpruivo/flutter_file_picker/issues)  
[Contributing](https://github.com/miguelpruivo/flutter_file_picker/blob/master/CONTRIBUTING.md)  

### License

![](https://pub.dev/static/hash-ejved1hf/img/material-icon-balance.svg)MIT ([license](https://pub.dev/packages/file_picker/license))

### Dependencies

[cross_file](https://pub.dev/packages/cross_file "^0.3.4+2"), [dbus](https://pub.dev/packages/dbus "^0.7.11"), [ffi](https://pub.dev/packages/ffi "^2.1.3"), [flutter](https://api.flutter.dev/), [flutter_plugin_android_lifecycle](https://pub.dev/packages/flutter_plugin_android_lifecycle "^2.0.22"), [flutter_web_plugins](https://api.flutter.dev/flutter/flutter_web_plugins/flutter_web_plugins-library.html), [path](https://pub.dev/packages/path "^1.9.0"), [plugin_platform_interface](https://pub.dev/packages/plugin_platform_interface "^2.1.8"), [web](https://pub.dev/packages/web "^1.1.0"), [win32](https://pub.dev/packages/win32 "^5.9.0")

### More

[Packages that depend on file_picker](https://pub.dev/packages?q=dependency%3Afile_picker)  
  
[Packages that implement file_picker](https://pub.dev/packages?q=implements-federated-plugin%3Afile_picker)

[Dart language](https://dart.dev/)[Report package](https://pub.dev/report?subject=package%3Afile_picker&url=https%3A%2F%2Fpub.dev%2Fpackages%2Ffile_picker)[Policy](https://pub.dev/policy)[Terms](https://www.google.com/intl/en/policies/terms/)[API Terms](https://developers.google.com/terms/)[Security](https://pub.dev/security)[Privacy](https://www.google.com/intl/en/policies/privacy/)[Help](https://pub.dev/help)[![RSS](https://pub.dev/static/hash-ejved1hf/img/rss-feed-icon.svg "RSS/atom feed")](https://pub.dev/feed.atom)[![bug report](https://pub.dev/static/hash-ejved1hf/img/bug-report-white-96px.png "Report an issue with this site")](https://github.com/dart-lang/pub-dev/issues/new?body=URL%3A+https%3A%2F%2Fpub.dev%2Fpackages%2Ffile_picker%0A%0A%3CDescribe+your+issue+or+suggestion+here%3E&title=%3CSummarize+your+issues+here%3E&labels=Area%3A+site+feedback)
import 'package:dart_client/dart_client.dart' as dart_client;
// import 'package:dart_client/l';

void main(List<String> arguments) async {
  // print('Hello world: ${dart_client.calculate()}!');
  // print(arguments.first);
  await dart_client.FileHandler.Run_Upload(filePath: arguments.first);
  // await dart_client.FileHandler.Download();
}

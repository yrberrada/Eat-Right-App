import 'package:webdav_client/webdav_client.dart';
import 'package:cross_file/cross_file.dart';
import 'package:crypto/crypto.dart';
import 'dart:typed_data';

Future<String> fileStoreUploadBytes(Uint8List bytes, String directory, String extension) async {
  const serverUrl = 'https://lars.d.umn.edu:443/zachary/cs3541-project';

  var client = newClient(
    serverUrl,
    user: 'hotDogsUser',
    password: 'JZ^I#0QnGd#dHQC@RPdH@PZaQ4D2kIss',
    debug: true,
  );

  var fileName = serverUrl + '/' + directory + '/' + sha256.convert(bytes).toString() + extension;

  await client.write(fileName, bytes);

  return fileName;
}

Future<String> fileStoreUploadXFile(XFile file, String directory, String extension) async {
  final fileBytes = await file.readAsBytes();
  return await fileStoreUploadBytes(fileBytes, directory, extension);
}

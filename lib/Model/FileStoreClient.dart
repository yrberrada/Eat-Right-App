import 'package:webdav_client/webdav_client.dart';
import 'package:cross_file/cross_file.dart';
import 'package:crypto/crypto.dart';
import 'dart:typed_data';

Future<String> fileStoreUploadBytes(Uint8List bytes, String directory, String extension) async {
  const serverUrl = 'https://lars.d.umn.edu:443/zachary/cs3541-project';

  // Open webdav client.
  var client = newClient(
    serverUrl,
    user: 'hotDogsUser',
    password: 'JZ^I#0QnGd#dHQC@RPdH@PZaQ4D2kIss',
    debug: true,
  );

  // Generate file name using its hash + provided extension.
  var fileName = serverUrl + '/' + directory + '/' + sha256.convert(bytes).toString() + extension;

  // Write file bytes to server.
  await client.write(fileName, bytes);

  return fileName;
}

Future<String> fileStoreUploadXFile(XFile file, String directory, String extension) async {
  // Read file bytes.
  final fileBytes = await file.readAsBytes();

  return await fileStoreUploadBytes(fileBytes, directory, extension);
}

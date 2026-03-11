import 'dart:convert';
import 'dart:typed_data';

import 'package:convert/convert.dart';
import 'package:cryptography/cryptography.dart';

const secret = "un1ErAFYwcRblAfLQkY5RN94jr5Kvt+9lPUPnk/+J0QoN94PlGQYGkxUqUggEqEOLjpgjdW3Qza+bjNClm8rzXiFnYij";

final algorithm = AesGcm.with256bits();

Future<SecretKey> deriveKey() async {
  final secretBytes = utf8.encode(secret);
  final hash = await Sha256().hash(secretBytes);
  return SecretKey(hash.bytes);
}


// Future<String> decrypt(String encryptedData) async {
//   final parts = encryptedData.split(":");

//   if (parts.length != 3) {
//     throw Exception("Encrypted string corrompue");
//   }

//   final iv = Uint8List.fromList(hex.decode(parts[0]));
//   final tag = Uint8List.fromList(hex.decode(parts[1]));
//   final data = Uint8List.fromList(hex.decode(parts[2]));

//   final key = await deriveKey();

//   final box = SecretBox(
//     data,
//     nonce: iv,
//     mac: Mac(tag),
//   );

//   final clearText = await algorithm.decrypt(
//     box,
//     secretKey: key,
//   );

//   return utf8.decode(clearText);
// }

Future<String> decrypt(String encryptedData) async {
  final parts = encryptedData.split(":");

  if (parts.length != 3) {
    throw Exception("Encrypted string corrompue");
  }

  final iv = Uint8List.fromList(hex.decode(parts[0]));
  final tag = Uint8List.fromList(hex.decode(parts[1]));
  final data = Uint8List.fromList(hex.decode(parts[2]));

  print("IV: $iv");
  print("Tag: $tag");
  print("Data: $data");

  final key = await deriveKey();
  print("Derived Key: ${await key.extractBytes()}");

  final box = SecretBox(
    data,
    nonce: iv,
    mac: Mac(tag),
  );

  try {
    final clearText = await algorithm.decrypt(
      box,
      secretKey: key,
    );

    return utf8.decode(clearText);
  } catch (e) {
    print("Erreur lors du déchiffrement : $e");
    rethrow;
  }
}

Future<void> main() async{
  print("Encrypted:");
  final testOrginal = "62afbdb2eb701d87caac1e8c9fa8f5b3:3951e083880ac156629acce69d8ec775:52a2f90352b7e08deda9";
  print(decrypt(testOrginal));

}
import 'dart:convert';
import 'dart:io';

Future<String> convertImageToBase64(File imageFile) async {
  final bytes = await imageFile.readAsBytes();
  return base64Encode(bytes);
}

import 'package:encrypt/encrypt.dart' as encrypt;
import 'dart:convert';

class AesEncryptionHelper {
  // لازم يكون المفتاح 32 حرف (AES-256)
  static final _key = encrypt.Key.fromUtf8('your_32_character_secret_key__');
  static final _iv = encrypt.IV.fromLength(16); // IV ثابت للطوارئ، ويفضل توليده عشوائيًا في الإنتاج

  static String encryptData(Map<String, dynamic> data) {
    final json = jsonEncode(data);
    final encrypter = encrypt.Encrypter(encrypt.AES(_key));
    final encrypted = encrypter.encrypt(json, iv: _iv);
    return encrypted.base64;
  }

  static Map<String, dynamic> decryptData(String base64Encrypted) {
    final encrypter = encrypt.Encrypter(encrypt.AES(_key));
    final decrypted = encrypter.decrypt64(base64Encrypted, iv: _iv);
    return jsonDecode(decrypted);
  }
}
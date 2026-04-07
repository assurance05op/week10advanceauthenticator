import 'package:encrypt/encrypt.dart';

class EncryptionHelper {
  static final _key = Key.fromUtf8('my32lengthsupersecretkey12345678'); // Usually 32 chars for AES-256. 
  // Wait, the instructions had 'my32lengthsupersecretkey1234567890' which is 34 chars! That will throw an error with AES since key needs to be 32 bytes for AES-256. Let me use 32 chars instead.
  // Actually I will provide exactly 32 chars. 'my32lengthsupersecretkey12345678'
  static final _iv = IV.fromLength(16);

  static String encrypt(String plainText) {
    final encrypter = Encrypter(AES(_key));
    final encrypted = encrypter.encrypt(plainText, iv: _iv);
    return encrypted.base64;
  }

  static String decrypt(String cipherText) {
    final encrypter = Encrypter(AES(_key));
    final decrypted = encrypter.decrypt(Encrypted.fromBase64(cipherText), iv: _iv);
    return decrypted;
  }
}

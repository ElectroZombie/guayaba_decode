library guayaba_decode_package;

import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';

import '../models/icon_model.dart' show IconModel;
import '../structs/cryptmap.dart';
import '../models/data_model.dart';
import '../utils/tuple.dart' show Tuple;

/// Thrown when decryption fails (wrong method, bad ciphertext, unsupported chars, etc.).
class DecryptionException implements Exception {
  final String message;
  const DecryptionException(this.message);
  @override
  String toString() => 'DecryptionException: $message';
}

class GuayabaDecode {
  static List<dynamic> _jsonData = [];
  static List<String> _charList = [];
  static CryptMap _cryptMap = CryptMap([]);

  static Map<int, Tuple<Tuple<Function, Function>, IconModel>> methodsMap = {
    1: Tuple(
        T: Tuple(
            T: GuayabaDecode.encryptMethod1, K: GuayabaDecode.decryptMethod1),
        K: IconModel(active: true)),
    2: Tuple(
        T: Tuple(
            T: GuayabaDecode.encryptMethod3, K: GuayabaDecode.decryptMethod3),
        K: IconModel(active: false)),
  };

  static Future<void> load() async {
    if (_charList.isEmpty) {
      _charList = await _loadCL();
      _cryptMap = CryptMap(_charList);
    }
  }

  static Future<String> _loadJson() async {
    return await rootBundle.loadString("assets/chars.json");
  }

  static Future<List<String>> _loadCL() async {
    String json = await _loadJson();
    _jsonData = await jsonDecode(json);
    return List.generate(_jsonData.length, (i) => _jsonData[i]['char']);
  }

  static String generateSalt({int length = 16}) {
    final rand = Random.secure();
    final codes = <int>[];
    for (int i = 0; i < length; i++) {
      codes.add(rand.nextInt(128) + 32); // Printable ASCII range
    }
    return codes.map((c) => String.fromCharCode(c)).join();
  }

  static String encryptMethod1(String text, {String? salt}) {
    // Generate or use provided salt
    final saltValue = salt ?? generateSalt();
    final data = _cryptMap.generateMap(salt: saltValue);

    String textEncrypt = "";
    for (int i = 0; i < text.length; i++) {
      textEncrypt += data.mAsciiUni[text[i]]!;
    }
    textEncrypt = _cryptMap.charList[data.firstPivot] +
        textEncrypt +
        _cryptMap.charList[data.gap];

    // Prepend salt if it was newly generated (not provided)
    final result = salt == null ? saltValue + textEncrypt : textEncrypt;
    return result;
  }

  static String encryptMethod3(String text, {String? salt}) {
    // Generate or use provided salt
    final saltValue = salt ?? generateSalt();
    final data = _cryptMap.generateSimpleMap(salt: saltValue);

    String textEncrypt = "";
    for (int i = 0; i < text.length; i++) {
      textEncrypt += data.mAsciiUni[text[i]]!;
    }

    textEncrypt = _cryptMap.charList[data.firstPivot] + textEncrypt;

    // Prepend salt if it was newly generated (not provided)
    final result = salt == null ? saltValue + textEncrypt : textEncrypt;
    return result;
  }

  static String decryptMethod1(String s, {String? salt}) {
    // Extract salt if not provided
    String saltValue = salt ?? "";
    String ciphertext = s;

    if (salt == null) {
      // Salt is 16 characters at the beginning
      if (s.length > 16) {
        saltValue = s.substring(0, 16);
        ciphertext = s.substring(16);
      }
    }

    try {
      // First char of ciphertext = char at pivot position
      // Last char of ciphertext = char at gap position
      if (ciphertext.length < 2) {
        throw const DecryptionException('Ciphertext is too short.');
      }

      final int pivot = _cryptMap.charList.indexOf(ciphertext[0]);
      final int gap = _cryptMap.charList.indexOf(ciphertext[ciphertext.length - 1]);
      if (pivot < 0 || gap < 0) {
        throw const DecryptionException(
            'Ciphertext frame characters are not in the Guayaba alphabet.');
      }

      final data2 = _cryptMap.regenerateMap(pivot, gap, salt: saltValue);

      String decrypt = "";
      for (int i = 1; i < ciphertext.length - 1; i++) {
        final mapped = data2.mUniAscii[ciphertext[i]];
        if (mapped == null) {
          throw const DecryptionException(
              'Ciphertext contains an unsupported character.');
        }
        decrypt += mapped;
      }
      return decrypt;
    } on DecryptionException {
      rethrow;
    } catch (e) {
      throw DecryptionException('Unable to decode Method 1 ciphertext: $e');
    }
  }

  static String decryptMethod3(String s, {String? salt}) {
    // Extract salt if not provided
    String saltValue = salt ?? "";
    String ciphertext = s;

    if (salt == null) {
      // Salt is 16 characters at the beginning
      if (s.length > 16) {
        saltValue = s.substring(0, 16);
        ciphertext = s.substring(16);
      }
    }

    try {
      if (ciphertext.length < 1) {
        throw const DecryptionException('Ciphertext is empty.');
      }

      final data = _cryptMap.generateSimpleMap(salt: saltValue);
      String decrypt = "";
      for (int i = 1; i < ciphertext.length; i++) {
        final mapped = data.mUniAscii[ciphertext[i]];
        if (mapped == null) {
          throw const DecryptionException(
              'Ciphertext contains an unsupported character.');
        }
        decrypt += mapped;
      }
      return decrypt;
    } on DecryptionException {
      rethrow;
    } catch (e) {
      throw DecryptionException('Unable to decode Method 3 ciphertext: $e');
    }
  }
}
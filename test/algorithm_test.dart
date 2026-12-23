import 'package:flutter_test/flutter_test.dart';
import 'package:guayaba_decode/services/guayaba_decode_package.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await GuayabaDecode.load();
  });

  group('Guayaba Decode Algorithm Tests', () {
    test('Method 1: Basic roundtrip', () {
      const original = 'Hello Guayaba Language 123';
      final encrypted = GuayabaDecode.encryptMethod1(original);
      final decrypted = GuayabaDecode.decryptMethod1(encrypted);
      expect(decrypted, equals(original));
    });

    test('Method 1: Single character', () {
      const original = 'A';
      final encrypted = GuayabaDecode.encryptMethod1(original);
      final decrypted = GuayabaDecode.decryptMethod1(encrypted);
      expect(decrypted, equals(original));
    });

    test('Method 1: Empty string', () {
      const original = '';
      final encrypted = GuayabaDecode.encryptMethod1(original);
      final decrypted = GuayabaDecode.decryptMethod1(encrypted);
      expect(decrypted, equals(original));
    });

    test('Method 1: Longer text (50+ chars)', () {
      const original = 'This is a longer text to test the encryption method number one with more content';
      final encrypted = GuayabaDecode.encryptMethod1(original);
      final decrypted = GuayabaDecode.decryptMethod1(encrypted);
      expect(decrypted, equals(original));
    });

    test('Method 1: Special characters', () {
      const original = '!@#\$%^&*()1234567890-=';
      final encrypted = GuayabaDecode.encryptMethod1(original);
      final decrypted = GuayabaDecode.decryptMethod1(encrypted);
      expect(decrypted, equals(original));
    });

    test('Method 1: Different encryptions differ', () {
      const original = 'Test consistency';
      final encrypted1 = GuayabaDecode.encryptMethod1(original);
      final encrypted2 = GuayabaDecode.encryptMethod1(original);
      expect(encrypted1, isNot(equals(encrypted2)));
      expect(GuayabaDecode.decryptMethod1(encrypted1), equals(original));
      expect(GuayabaDecode.decryptMethod1(encrypted2), equals(original));
    });

    test('Method 3: Basic roundtrip', () {
      const original = 'Hello Method 3';
      final encrypted = GuayabaDecode.encryptMethod3(original);
      final decrypted = GuayabaDecode.decryptMethod3(encrypted);
      expect(decrypted, equals(original));
    });

    test('Method 3: Single character', () {
      const original = 'X';
      final encrypted = GuayabaDecode.encryptMethod3(original);
      final decrypted = GuayabaDecode.decryptMethod3(encrypted);
      expect(decrypted, equals(original));
    });

    test('Method 3: Longer text (50+ chars)', () {
      const original = 'This is a longer text to test the encryption method number three with more content';
      final encrypted = GuayabaDecode.encryptMethod3(original);
      final decrypted = GuayabaDecode.decryptMethod3(encrypted);
      expect(decrypted, equals(original));
    });

    test('Method 3: Special characters', () {
      const original = '!@#\$%^&*()1234567890-=';
      final encrypted = GuayabaDecode.encryptMethod3(original);
      final decrypted = GuayabaDecode.decryptMethod3(encrypted);
      expect(decrypted, equals(original));
    });

    test('Method 3: Different encryptions differ', () {
      const original = 'Test consistency 3';
      final encrypted1 = GuayabaDecode.encryptMethod3(original);
      final encrypted2 = GuayabaDecode.encryptMethod3(original);
      expect(encrypted1, isNot(equals(encrypted2)));
      expect(GuayabaDecode.decryptMethod3(encrypted1), equals(original));
      expect(GuayabaDecode.decryptMethod3(encrypted2), equals(original));
    });

    test('Method 1 throws on malformed ciphertext', () {
  expect(() => GuayabaDecode.decryptMethod1(''), throwsA(isA<DecryptionException>()));
  expect(() => GuayabaDecode.decryptMethod1('x'), throwsA(isA<DecryptionException>()));
});

test('Method 3 throws on malformed ciphertext', () {
  expect(() => GuayabaDecode.decryptMethod3(''), throwsA(isA<DecryptionException>()));
});

test('Method 1 throws on bad pivot/gap characters', () {
  expect(() => GuayabaDecode.decryptMethod1('\u{FA2D}x\u{FA2D}'),
      throwsA(isA<DecryptionException>()));
});

test('MethodsMap has 2 entries', () {
      expect(GuayabaDecode.methodsMap.length, equals(2));
    });

    test('Method 1 tuple has functions', () {
      final method = GuayabaDecode.methodsMap[1];
      expect(method, isNotNull);
      expect(method?.T, isNotNull);
      expect(method?.K, isNotNull);
    });

    test('Method 2 tuple maps to sequential implementation', () {
      final method = GuayabaDecode.methodsMap[2];
      expect(method, isNotNull);
      expect(method?.T, isNotNull);
      expect(method?.K, isNotNull);
    });
  });
}

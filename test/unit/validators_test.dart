import 'package:flutter_test/flutter_test.dart';

// Inline validators matching what forms use
String? validateRequired(String? value) {
  if (value == null || value.trim().isEmpty) return 'Required';
  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) return 'Required';
  if (!value.contains('@')) return 'Invalid email';
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'Required';
  if (value.length < 6) return 'Too short';
  return null;
}

void main() {
  group('validateRequired', () {
    test('returns error for null', () {
      expect(validateRequired(null), isNotNull);
    });

    test('returns error for empty string', () {
      expect(validateRequired(''), isNotNull);
    });

    test('returns error for whitespace only', () {
      expect(validateRequired('   '), isNotNull);
    });

    test('returns null for valid input', () {
      expect(validateRequired('Ana'), isNull);
    });
  });

  group('validateEmail', () {
    test('returns error for null', () {
      expect(validateEmail(null), isNotNull);
    });

    test('returns error for missing @', () {
      expect(validateEmail('invalid'), isNotNull);
    });

    test('returns null for valid email', () {
      expect(validateEmail('ana@test.com'), isNull);
    });
  });

  group('validatePassword', () {
    test('returns error for null', () {
      expect(validatePassword(null), isNotNull);
    });

    test('returns error for short password', () {
      expect(validatePassword('12345'), isNotNull);
    });

    test('returns null for 6+ chars', () {
      expect(validatePassword('123456'), isNull);
    });
  });
}

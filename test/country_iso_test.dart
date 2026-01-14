import 'package:country_iso/country_iso.dart';
import 'package:test/test.dart';

void main() {
  group('CountryISO', () {
    group('alpha3()', () {
      test('should return correct alpha-3 code for Nigeria (ng)', () {
        expect(CountryISO.alpha3('ng'), equals('NGA'));
      });

      test('should return correct alpha-3 code for United States (us)', () {
        expect(CountryISO.alpha3('us'), equals('USA'));
      });

      test('should be case-insensitive', () {
        expect(CountryISO.alpha3('NG'), equals('NGA'));
        expect(CountryISO.alpha3('Us'), equals('USA'));
        expect(CountryISO.alpha3('uS'), equals('USA'));
      });

      test('should return null for invalid country codes', () {
        expect(CountryISO.alpha3('xx'), isNull);
        expect(CountryISO.alpha3('zz'), isNull);
        expect(CountryISO.alpha3(''), isNull);
      });
    });

    group('numeric()', () {
      test('should return correct numeric code for Nigeria (ng)', () {
        expect(CountryISO.numeric('ng'), equals('566'));
      });

      test('should return correct numeric code for United States (us)', () {
        expect(CountryISO.numeric('us'), equals('840'));
      });

      test('should be case-insensitive', () {
        expect(CountryISO.numeric('NG'), equals('566'));
        expect(CountryISO.numeric('Us'), equals('840'));
        expect(CountryISO.numeric('uS'), equals('840'));
      });

      test('should return null for invalid country codes', () {
        expect(CountryISO.numeric('xx'), isNull);
        expect(CountryISO.numeric('zz'), isNull);
        expect(CountryISO.numeric(''), isNull);
      });
    });

    group('name()', () {
      test('should return correct country name for Nigeria (ng)', () {
        expect(CountryISO.name('ng'), equals('Nigeria'));
      });

      test('should return correct country name for United States (us)', () {
        expect(CountryISO.name('us'), equals('United States of America'));
      });

      test('should be case-insensitive', () {
        expect(CountryISO.name('NG'), equals('Nigeria'));
        expect(CountryISO.name('Us'), equals('United States of America'));
        expect(CountryISO.name('uS'), equals('United States of America'));
      });

      test('should return null for invalid country codes', () {
        expect(CountryISO.name('xx'), isNull);
        expect(CountryISO.name('zz'), isNull);
        expect(CountryISO.name(''), isNull);
      });
    });

    group('Additional country tests', () {
      test('should handle various countries correctly', () {
        // Test a few more countries to ensure data integrity
        expect(CountryISO.alpha3('ca'), equals('CAN'));
        expect(CountryISO.numeric('ca'), equals('124'));
        expect(CountryISO.name('ca'), equals('Canada'));

        expect(CountryISO.alpha3('gb'), equals('GBR'));
        expect(CountryISO.numeric('gb'), equals('826'));
        expect(CountryISO.name('gb'), equals('United Kingdom'));

        expect(CountryISO.alpha3('de'), equals('DEU'));
        expect(CountryISO.numeric('de'), equals('276'));
        expect(CountryISO.name('de'), equals('Germany'));
      });
    });

    group('flagCode()', () {
      test('should return normalized lowercase code for valid countries', () {
        expect(CountryISO.flagCode('ng'), equals('ng'));
        expect(CountryISO.flagCode('us'), equals('us'));
        expect(CountryISO.flagCode('ca'), equals('ca'));
      });

      test('should normalize uppercase codes to lowercase', () {
        expect(CountryISO.flagCode('NG'), equals('ng'));
        expect(CountryISO.flagCode('US'), equals('us'));
        expect(CountryISO.flagCode('GB'), equals('gb'));
      });

      test('should handle mixed case codes', () {
        expect(CountryISO.flagCode('Ng'), equals('ng'));
        expect(CountryISO.flagCode('Us'), equals('us'));
        expect(CountryISO.flagCode('cA'), equals('ca'));
      });

      test('should return null for invalid codes', () {
        expect(CountryISO.flagCode('xx'), isNull);
        expect(CountryISO.flagCode('zz'), isNull);
        expect(CountryISO.flagCode(''), isNull);
        expect(CountryISO.flagCode('abc'), isNull);
      });
    });

    group('isValid()', () {
      test('should return true for valid country codes', () {
        expect(CountryISO.isValid('ng'), isTrue);
        expect(CountryISO.isValid('us'), isTrue);
        expect(CountryISO.isValid('ca'), isTrue);
        expect(CountryISO.isValid('gb'), isTrue);
      });

      test('should be case-insensitive', () {
        expect(CountryISO.isValid('NG'), isTrue);
        expect(CountryISO.isValid('US'), isTrue);
        expect(CountryISO.isValid('Ng'), isTrue);
        expect(CountryISO.isValid('uS'), isTrue);
      });

      test('should return false for invalid codes', () {
        expect(CountryISO.isValid('xx'), isFalse);
        expect(CountryISO.isValid('zz'), isFalse);
        expect(CountryISO.isValid(''), isFalse);
        expect(CountryISO.isValid('abc'), isFalse);
        expect(CountryISO.isValid('123'), isFalse);
      });
    });
  });
}

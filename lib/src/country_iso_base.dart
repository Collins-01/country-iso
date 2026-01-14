import 'country_iso_map.dart';

/// A utility class for converting ISO 3166-1 alpha-2 country codes to other formats.
///
/// This class provides static methods to convert two-letter country codes (e.g., "ng", "us")
/// to their corresponding alpha-3 codes, numeric codes, and official country names.
///
/// All input codes are case-insensitive and will return null for invalid or unknown codes.
class CountryISO {
  /// Private constructor to prevent instantiation.
  CountryISO._();

  /// Converts an ISO 3166-1 alpha-2 country code to its alpha-3 equivalent.
  ///
  /// Takes a two-letter country code (case-insensitive) and returns the
  /// corresponding three-letter ISO alpha-3 code.
  ///
  /// Example:
  /// ```dart
  /// CountryISO.alpha3('ng'); // Returns 'NGA'
  /// CountryISO.alpha3('US'); // Returns 'USA'
  /// CountryISO.alpha3('xx'); // Returns null
  /// ```
  ///
  /// [alpha2] The ISO 3166-1 alpha-2 country code (case-insensitive).
  /// Returns the ISO alpha-3 code or null if the code is invalid.
  static String? alpha3(String alpha2) {
    final normalizedCode = alpha2.toLowerCase();
    return countryData[normalizedCode]?['alpha3'];
  }

  /// Converts an ISO 3166-1 alpha-2 country code to its numeric equivalent.
  ///
  /// Takes a two-letter country code (case-insensitive) and returns the
  /// corresponding three-digit ISO numeric code as a string.
  ///
  /// Example:
  /// ```dart
  /// CountryISO.numeric('ng'); // Returns '566'
  /// CountryISO.numeric('US'); // Returns '840'
  /// CountryISO.numeric('xx'); // Returns null
  /// ```
  ///
  /// [alpha2] The ISO 3166-1 alpha-2 country code (case-insensitive).
  /// Returns the ISO numeric code as a string or null if the code is invalid.
  static String? numeric(String alpha2) {
    final normalizedCode = alpha2.toLowerCase();
    return countryData[normalizedCode]?['numeric'];
  }

  /// Converts an ISO 3166-1 alpha-2 country code to its official country name.
  ///
  /// Takes a two-letter country code (case-insensitive) and returns the
  /// official country name as defined in ISO 3166-1.
  ///
  /// Example:
  /// ```dart
  /// CountryISO.name('ng'); // Returns 'Nigeria'
  /// CountryISO.name('US'); // Returns 'United States of America'
  /// CountryISO.name('xx'); // Returns null
  /// ```
  ///
  /// [alpha2] The ISO 3166-1 alpha-2 country code (case-insensitive).
  /// Returns the official country name or null if the code is invalid.
  static String? name(String alpha2) {
    final normalizedCode = alpha2.toLowerCase();
    return countryData[normalizedCode]?['name'];
  }

  /// Validates and normalizes an ISO 3166-1 alpha-2 country code for flag display.
  ///
  /// Takes any case country code and returns the lowercase alpha-2 code that
  /// can be used with flag libraries and emoji systems in Flutter apps.
  /// This is the most common format needed for displaying country flags.
  ///
  /// Example:
  /// ```dart
  /// CountryISO.flagCode('NG'); // Returns 'ng'
  /// CountryISO.flagCode('us'); // Returns 'us'
  /// CountryISO.flagCode('XX'); // Returns null
  /// ```
  ///
  /// [alpha2] The ISO 3166-1 alpha-2 country code (case-insensitive).
  /// Returns the normalized lowercase alpha-2 code or null if invalid.
  ///
  /// **Usage with Flutter flag libraries:**
  /// ```dart
  /// // With country_flags package
  /// String? code = CountryISO.flagCode('US');
  /// if (code != null) {
  ///   return CountryFlag.fromCountryCode(code);
  /// }
  ///
  /// // With flag emoji
  /// String? code = CountryISO.flagCode('ng');
  /// if (code != null) {
  ///   return Text('🇳🇬'); // Use code to generate flag emoji
  /// }
  /// ```
  static String? flagCode(String alpha2) {
    final normalizedCode = alpha2.toLowerCase();
    return countryData.containsKey(normalizedCode) ? normalizedCode : null;
  }

  /// Checks if a given string is a valid ISO 3166-1 alpha-2 country code.
  ///
  /// Takes a two-letter country code (case-insensitive) and returns true
  /// if it exists in the ISO 3166-1 standard.
  ///
  /// Example:
  /// ```dart
  /// CountryISO.isValid('ng'); // Returns true
  /// CountryISO.isValid('US'); // Returns true
  /// CountryISO.isValid('xx'); // Returns false
  /// ```
  ///
  /// [alpha2] The ISO 3166-1 alpha-2 country code to validate (case-insensitive).
  /// Returns true if the code is valid, false otherwise.
  static bool isValid(String alpha2) {
    final normalizedCode = alpha2.toLowerCase();
    return countryData.containsKey(normalizedCode);
  }
}

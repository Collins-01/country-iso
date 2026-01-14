/// A pure Dart package for converting ISO 3166-1 alpha-2 country codes.
///
/// This library provides utilities to convert two-letter country codes (e.g., "ng", "us")
/// to their corresponding alpha-3 codes, numeric codes, and official country names.
///
/// **Perfect for Flutter flag display!** Use [CountryISO.flagCode] to get normalized
/// alpha-2 codes that work with popular Flutter flag libraries.
///
/// The main class [CountryISO] provides static methods for all conversions:
/// - [CountryISO.flagCode] - Get normalized alpha-2 code for flag display (most common)
/// - [CountryISO.isValid] - Validate country codes
/// - [CountryISO.alpha3] - Convert to ISO alpha-3 code
/// - [CountryISO.numeric] - Convert to ISO numeric code
/// - [CountryISO.name] - Convert to official country name
///
/// All methods accept case-insensitive input and return null for invalid codes.
library;

export 'src/country_iso_base.dart';

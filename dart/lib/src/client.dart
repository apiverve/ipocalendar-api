import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

/// Validation rule for a parameter.
class ValidationRule {
  final String type;
  final bool required;
  final num? min;
  final num? max;
  final int? minLength;
  final int? maxLength;
  final String? format;
  final List<String>? enumValues;

  const ValidationRule({
    required this.type,
    required this.required,
    this.min,
    this.max,
    this.minLength,
    this.maxLength,
    this.format,
    this.enumValues,
  });
}

/// Exception thrown when parameter validation fails.
class IpocalendarValidationException implements Exception {
  final List<String> errors;

  IpocalendarValidationException(this.errors);

  @override
  String toString() => 'IpocalendarValidationException: ${errors.join("; ")}';
}

/// Format validation patterns.
final _formatPatterns = {
  'email': RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$'),
  'url': RegExp(r'^https?://.+'),
  'ip': RegExp(r'^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$|^([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}$'),
  'date': RegExp(r'^\d{4}-\d{2}-\d{2}$'),
  'hexColor': RegExp(r'^#?([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$'),
};

/// IPO Calendar API client.
///
/// For more information, visit: https://apiverve.com/marketplace/ipocalendar?utm_source=dart&utm_medium=referral&utm_content=readme
///
/// Parameters:
/// * [from] - Start date (YYYY-MM-DD) for the deal's latest activity: priced, withdrawn, effective or last filing. Defaults to 30 days before to. [format: date]
/// * [to] - End date (YYYY-MM-DD). Defaults to today, or 30 days after from. The range can span up to 366 days. [format: date]
/// * [status] - filed, effective, priced, withdrawn, or upcoming (filed or effective)
/// * [company] - Part of the company name, at least 2 letters or digits. Searches every deal on record, not just the date range.
/// * [ticker] - The proposed or listed ticker. Searches every deal on record.
/// * [limit] - Results to return, 1-200. Paid plans default to 50; the Free plan returns 10. [min: 1, max: 200]
class IpocalendarClient {
  final String apiKey;
  final String baseUrl;
  final http.Client _httpClient;

  /// Validation rules for parameters.
  static final Map<String, ValidationRule> _validationRules = <String, ValidationRule>{
    'from': ValidationRule(type: 'string', required: false, format: 'date'),
    'to': ValidationRule(type: 'string', required: false, format: 'date'),
    'status': ValidationRule(type: 'string', required: false),
    'company': ValidationRule(type: 'string', required: false),
    'ticker': ValidationRule(type: 'string', required: false),
    'limit': ValidationRule(type: 'integer', required: false, min: 1, max: 200),
  };

  IpocalendarClient(this.apiKey, {
    this.baseUrl = 'https://api.apiverve.com/v1/ipocalendar',
    http.Client? httpClient,
  }) : _httpClient = httpClient ?? http.Client();

  /// Validates parameters against defined rules.
  /// Throws [IpocalendarValidationException] if validation fails.
  void _validateParams(Map<String, dynamic> params) {
    final errors = <String>[];

    for (final entry in _validationRules.entries) {
      final paramName = entry.key;
      final rule = entry.value;
      final value = params[paramName];

      // Check required
      if (rule.required && (value == null || (value is String && value.isEmpty))) {
        errors.add('Required parameter [$paramName] is missing');
        continue;
      }

      if (value == null) continue;

      // Type-specific validation
      if (rule.type == 'integer' || rule.type == 'number') {
        final numValue = value is num ? value : num.tryParse(value.toString());
        if (numValue == null) {
          errors.add('Parameter [$paramName] must be a valid ${rule.type}');
          continue;
        }
        if (rule.min != null && numValue < rule.min!) {
          errors.add('Parameter [$paramName] must be at least ${rule.min}');
        }
        if (rule.max != null && numValue > rule.max!) {
          errors.add('Parameter [$paramName] must be at most ${rule.max}');
        }
      } else if (rule.type == 'string' && value is String) {
        if (rule.minLength != null && value.length < rule.minLength!) {
          errors.add('Parameter [$paramName] must be at least ${rule.minLength} characters');
        }
        if (rule.maxLength != null && value.length > rule.maxLength!) {
          errors.add('Parameter [$paramName] must be at most ${rule.maxLength} characters');
        }
        if (rule.format != null && _formatPatterns.containsKey(rule.format)) {
          if (!_formatPatterns[rule.format]!.hasMatch(value)) {
            errors.add('Parameter [$paramName] must be a valid ${rule.format}');
          }
        }
      }

      // Enum validation
      if (rule.enumValues != null && rule.enumValues!.isNotEmpty) {
        if (!rule.enumValues!.contains(value.toString())) {
          errors.add('Parameter [$paramName] must be one of: ${rule.enumValues!.join(", ")}');
        }
      }
    }

    if (errors.isNotEmpty) {
      throw IpocalendarValidationException(errors);
    }
  }

  /// Execute a request to the IPO Calendar API.
  ///
  /// Parameters are validated before sending the request.
  Future<IpocalendarResponse> execute(Map<String, dynamic> params) async {
    // Validate parameters
    _validateParams(params);
    if (apiKey.isEmpty) {
      throw IpocalendarException('API key is required. Get your API key at: https://apiverve.com');
    }

    try {
      final uri = Uri.parse(baseUrl).replace(
        queryParameters: params.map((key, value) => MapEntry(key, value.toString())),
      );

      final response = await _httpClient.get(
        uri,
        headers: {
          'x-api-key': apiKey,
        },
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return IpocalendarResponse.fromJson(json);
      } else if (response.statusCode == 401) {
        throw IpocalendarException('Invalid API key');
      } else if (response.statusCode == 404) {
        throw IpocalendarException('Resource not found');
      } else {
        throw IpocalendarException('API error: ${response.statusCode}');
      }
    } catch (e) {
      if (e is IpocalendarException) rethrow;
      throw IpocalendarException('Request failed: $e');
    }
  }


  /// Close the HTTP client.
  void close() {
    _httpClient.close();
  }
}

/// Exception thrown by the IPO Calendar API client.
class IpocalendarException implements Exception {
  final String message;

  IpocalendarException(this.message);

  @override
  String toString() => 'IpocalendarException: $message';
}

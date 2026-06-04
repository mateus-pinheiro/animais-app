import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_config.dart';
import 'api_exception.dart';

/// Thin JSON HTTP client over the local API. Decodes responses, and turns
/// non-2xx into [ApiException]. Pass [bearer] to authenticate a request.
class ApiClient {
  ApiClient({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? ApiConfig.baseUrl;

  final http.Client _client;
  final String _baseUrl;

  Future<dynamic> get(String path, {String? bearer}) =>
      _send('GET', path, bearer: bearer);

  Future<dynamic> post(String path, {Object? body, String? bearer}) =>
      _send('POST', path, body: body, bearer: bearer);

  Future<dynamic> patch(String path, {Object? body, String? bearer}) =>
      _send('PATCH', path, body: body, bearer: bearer);

  Future<dynamic> put(String path, {Object? body, String? bearer}) =>
      _send('PUT', path, body: body, bearer: bearer);

  Future<dynamic> _send(
    String method,
    String path, {
    Object? body,
    String? bearer,
  }) async {
    final Uri uri = Uri.parse('$_baseUrl$path');
    final Map<String, String> headers = <String, String>{
      'Accept': 'application/json',
      if (body != null) 'Content-Type': 'application/json',
      if (bearer != null) 'Authorization': 'Bearer $bearer',
    };
    final http.Request request = http.Request(method, uri)..headers.addAll(headers);
    if (body != null) request.body = jsonEncode(body);

    final http.StreamedResponse streamed = await _client.send(request);
    final http.Response response = await http.Response.fromStream(streamed);

    final dynamic decoded =
        response.body.isEmpty ? null : jsonDecode(response.body);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final String message = decoded is Map<String, dynamic>
          ? (decoded['error'] as String? ?? 'Request failed')
          : 'Request failed';
      final String? code =
          decoded is Map<String, dynamic> ? decoded['code'] as String? : null;
      throw ApiException(response.statusCode, message, code: code);
    }
    return decoded;
  }
}

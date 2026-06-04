/// Error raised by [ApiClient] for non-2xx responses, carrying the server's
/// status code and (when present) its `error`/`code` body.
class ApiException implements Exception {
  const ApiException(this.statusCode, this.message, {this.code});

  final int statusCode;
  final String message;
  final String? code;

  bool get isNotFound => statusCode == 404;

  @override
  String toString() => 'ApiException($statusCode, $message)';
}

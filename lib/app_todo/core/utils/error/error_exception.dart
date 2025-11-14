class ErrorException implements Exception {
  final String message;
  final StackTrace? stackTrace;

  ErrorException(this.message, {this.stackTrace});

  @override
  String toString() => "ErrorException: $message";
}

/// Errors from the notices backend. The repository maps Dio and parsing
/// errors to these, so the UI shows a friendly message, never a raw error.
sealed class NoticeFailure implements Exception {
  const NoticeFailure();
}

/// The device is offline or the server could not be reached.
final class NoticeNetworkFailure extends NoticeFailure {
  const NoticeNetworkFailure();

  @override
  String toString() => 'NoticeNetworkFailure()';
}

/// The server answered with an error status.
final class NoticeServerFailure extends NoticeFailure {
  const NoticeServerFailure([this.statusCode]);

  final int? statusCode;

  @override
  String toString() => 'NoticeServerFailure(statusCode: $statusCode)';
}

/// Anything else, such as a response we could not parse.
final class NoticeUnexpectedFailure extends NoticeFailure {
  const NoticeUnexpectedFailure(this.cause);

  final Object cause;

  @override
  String toString() => 'NoticeUnexpectedFailure($cause)';
}

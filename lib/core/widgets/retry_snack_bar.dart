import 'package:material_ui/material_ui.dart';

/// Shows a calm message with a Retry action, replacing any current one.
/// Takes the messenger, not a context, so it is safe after an `await`.
void showRetrySnackBar(
  ScaffoldMessengerState messenger, {
  required String message,
  required String retryLabel,
  required VoidCallback onRetry,
}) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(label: retryLabel, onPressed: onRetry),
      ),
    );
}

import 'package:material_ui/material_ui.dart';

/// Shows a short message with one action (Retry, Undo), replacing any
/// current one. Takes the messenger, so it is safe after an `await`.
void showActionSnackBar(
  ScaffoldMessengerState messenger, {
  required String message,
  required String actionLabel,
  required VoidCallback onAction,
}) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(label: actionLabel, onPressed: onAction),
        // With an action, Flutter keeps a snackbar until tapped; an Undo
        // that never leaves goes stale (and stays in the old language).
        persist: false,
        duration: const Duration(seconds: 6),
      ),
    );
}

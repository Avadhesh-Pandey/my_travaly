import 'package:flutter/material.dart';

class SnackbarUtility {
  SnackbarUtility._();

  /// Shows a standard snackbar with a given message.
  /// Requires the [context] to find the ScaffoldMessenger.
  /// The [message] is the text displayed in the snackbar.
  static void showSnackbar(
      BuildContext context,
      String message, {
        Duration duration = const Duration(seconds: 4),
        Color backgroundColor = Colors.black,
        Color textColor = Colors.white,
        SnackBarAction? action,
      }) {
    // Ensure the message is not empty
    if (message.isEmpty) {
      return;
    }

    // Clear any previous snackbars to prevent a queue build-up
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: textColor),
        ),
        duration: duration,
        backgroundColor: backgroundColor,
        action: action,
      ),
    );
  }

  /// Shows a success-themed snackbar
  static void showSuccessSnackbar(
      BuildContext context,
      String message,
      ) {
    showSnackbar(
      context,
      message,
      backgroundColor: Theme.of(context).colorScheme.primary,
    );
  }

  /// Shows an error-themed snackbar (red).
  static void showErrorSnackbar(
      BuildContext context,
      String message,
      ) {
    showSnackbar(
      context,
      message,
      backgroundColor: Colors.red.shade700,
    );
  }
}
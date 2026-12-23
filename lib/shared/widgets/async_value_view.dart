import 'package:dgte_degrees/core/auth/firebase_session_failure.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/widgets/message_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:material_ui/material_ui.dart';

/// Shows an [AsyncValue] the same way on every screen: a progress indicator while loading,
/// the failure with a retry button, the [empty] state, or the [data].
///
/// A failure the API answered shows its own message, written for the customer. No answer
/// ([ApiNetworkFailure]) or an unreadable one ([ApiUnexpected], or any other error) shows the
/// app's own text: their details are for logs, not for the screen.
class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({
    required this.value,
    required this.data,
    this.onRetry,
    this.isEmpty,
    this.empty,
    super.key,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;

  /// Shown as a retry button with a failure, when given.
  final VoidCallback? onRetry;

  /// Whether a value counts as empty, which then shows [empty].
  final bool Function(T data)? isEmpty;
  final Widget? empty;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final loading = Center(
      child: CircularProgressIndicator(semanticsLabel: l10n.loading),
    );
    return switch (value) {
      // Trying again after a failure is loading too.
      AsyncValue(isLoading: true, hasValue: false) => loading,
      AsyncData(:final value) =>
        empty != null && (isEmpty?.call(value) ?? false) ? empty! : data(value),
      AsyncError(:final error) => MessageView(
        icon: _cause(error) is ApiNetworkFailure
            ? Icons.cloud_off_outlined
            : Icons.error_outline,
        message: failureMessage(error, l10n),
        actionLabel: l10n.retry,
        onAction: onRetry,
      ),
      AsyncLoading() => loading,
    };
  }

  /// The text to show for [error].
  static String failureMessage(Object error, AppLocalizations l10n) =>
      switch (_cause(error)) {
        ApiNetworkFailure() => l10n.errorOffline,
        ApiUnexpected() => l10n.errorUnexpected,
        ApiFailure(:final message) => message,
        FirebaseSessionFailure(:final problem) => switch (problem) {
          FirebaseSessionProblem.offline => l10n.errorOffline,
          FirebaseSessionProblem.wrongPassword => l10n.firebaseWrongPassword,
          FirebaseSessionProblem.emailInUse => l10n.firebaseEmailInUse,
          FirebaseSessionProblem.invalidEmail => l10n.firebaseInvalidEmail,
          FirebaseSessionProblem.tooManyRequests =>
            l10n.firebaseTooManyRequests,
          FirebaseSessionProblem.unavailable => l10n.firebaseUnavailable,
        },
        _ => l10n.errorUnexpected,
      };

  static Object _cause(Object error) =>
      error is ProviderException ? error.exception : error;
}

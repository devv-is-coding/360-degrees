import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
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
    return switch (value) {
      AsyncData(:final value) =>
        empty != null && (isEmpty?.call(value) ?? false) ? empty! : data(value),
      AsyncError(:final error) => _FailureView(
        message: failureMessage(error, l10n),
        retryLabel: l10n.retry,
        onRetry: onRetry,
      ),
      AsyncLoading() => Center(
        child: CircularProgressIndicator(semanticsLabel: l10n.loading),
      ),
    };
  }

  /// The text to show for [error].
  static String failureMessage(Object error, AppLocalizations l10n) {
    final cause = error is ProviderException ? error.exception : error;
    return switch (cause) {
      ApiNetworkFailure() => l10n.errorOffline,
      ApiUnexpected() => l10n.errorUnexpected,
      ApiFailure(:final message) => message,
      _ => l10n.errorUnexpected,
    };
  }
}

class _FailureView extends StatelessWidget {
  const _FailureView({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final onRetry = this.onRetry;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton(onPressed: onRetry, child: Text(retryLabel)),
            ],
          ],
        ),
      ),
    );
  }
}

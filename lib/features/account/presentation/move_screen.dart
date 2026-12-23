import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/features/account/data/transfer_controller.dart';
import 'package:dgte_degrees/features/account/data/transfer_progress.dart';
import 'package:dgte_degrees/features/account/data/transfer_status.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_failure.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:dgte_degrees/shared/forms/submit_button.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Where the customer's request to move here stands (docs/API.md, *Moving to this agency*):
/// they can withdraw it while it waits, and sign in once it is granted.
class MoveScreen extends ConsumerStatefulWidget {
  const MoveScreen({this.from, super.key});

  final String? from;

  @override
  ConsumerState<MoveScreen> createState() => _MoveScreenState();
}

class _MoveScreenState extends ConsumerState<MoveScreen> with Submission {
  void _toSignIn() =>
      context.go(AppRoute.withReturn(AppRoute.signIn.path, widget.from));

  /// Forgets a request that is over, and goes back to sign-in.
  Future<void> _close() async {
    final closed = await run(
      () => ref.read(transferControllerProvider.notifier).close(),
    );
    if (closed && mounted) _toSignIn();
  }

  Future<void> _withdraw() =>
      run(() => ref.read(transferControllerProvider.notifier).withdraw());

  void _checkAgain() => ref.invalidate(transferControllerProvider);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final transfer = ref.watch(transferControllerProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.moveTitle)),
      body: SafeArea(
        top: false,
        child: AsyncValueView(
          value: transfer,
          onRetry: _checkAgain,
          data: (progress) {
            final (title, body) = _words(progress, l10n);
            final waiting = _isWaiting(progress);
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: ContentWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Semantics(
                      header: true,
                      // Read out when the answer to a check or a withdrawal changes it.
                      liveRegion: true,
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                    if (body != null) ...[
                      const SizedBox(height: 12),
                      Text(body, style: Theme.of(context).textTheme.bodyLarge),
                    ],
                    const SizedBox(height: 32),
                    FormFailure(failure: failure),
                    if (waiting) ...[
                      SubmitButton(
                        label: l10n.moveCheckAgain,
                        busy: busy || transfer.isLoading,
                        onPressed: _checkAgain,
                      ),
                      const SizedBox(height: 12),
                      if (_canWithdraw(progress))
                        OutlinedButton(
                          onPressed: busy ? null : _withdraw,
                          child: Text(l10n.moveWithdraw),
                        ),
                    ] else
                      SubmitButton(
                        label: (progress?.isGranted ?? false)
                            ? l10n.signInAction
                            : l10n.done,
                        busy: busy,
                        onPressed: _close,
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  static TransferStatus? _status(TransferProgress? progress) =>
      progress is TransferOpen ? progress.request.status : null;

  static bool _canWithdraw(TransferProgress? progress) =>
      _status(progress) == TransferStatus.pending;

  static bool _isWaiting(TransferProgress? progress) =>
      _canWithdraw(progress) || _status(progress) == TransferStatus.unknown;

  /// The title and the text for where the request stands.
  static (String, String?) _words(
    TransferProgress? progress,
    AppLocalizations l10n,
  ) {
    if (progress == null) return (l10n.moveNone, null);
    if (progress is! TransferOpen) {
      return (l10n.moveReleased, l10n.moveReleasedBody);
    }
    final request = progress.request;
    final reason = request.declineReason;
    return switch (request.status) {
      TransferStatus.pending => (
        l10n.movePending(request.fromAgency),
        l10n.movePendingBody(request.toAgency),
      ),
      TransferStatus.released => (l10n.moveReleased, l10n.moveReleasedBody),
      TransferStatus.declined => (
        l10n.moveDeclined(request.fromAgency),
        reason == null || reason.isEmpty
            ? l10n.moveDeclinedBody
            : l10n.moveDeclinedReason(reason),
      ),
      TransferStatus.cancelled => (
        l10n.moveCancelled,
        l10n.moveCancelledBody(request.fromAgency),
      ),
      TransferStatus.unknown => (l10n.moveUnknown, null),
    };
  }
}

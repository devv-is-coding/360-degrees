import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// A [Submission] of a form: checked first, and kept as typed when it fails, with the server's
/// words beside the field they are about (docs/API.md, *Validation (422)*).
mixin FormSubmission<T extends ConsumerStatefulWidget> on Submission<T> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Map<String, String> _fieldErrors = const {};

  /// The names, as the API gives them, of the fields this form shows.
  Set<String> get fieldNames;

  /// What the server said about the field [name], until it is edited.
  String? serverError(String name) => _fieldErrors[name];

  /// The field [name] changed: what the server said about it no longer holds.
  void edited(String name) {
    if (_fieldErrors.containsKey(name)) {
      _fieldErrors = {..._fieldErrors}..remove(name);
    }
  }

  /// Checks the form, then runs [send]; true once it worked.
  Future<bool> submit(Future<void> Function() send) async {
    if (busy) return false;
    _fieldErrors = const {};
    if (!_check()) {
      clearFailure();
      return false;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    final sent = await run(send);
    if (_fieldErrors.isNotEmpty && mounted) _check();
    return sent;
  }

  /// Puts each error beside its field, and leaves the ones no field here can show.
  @override
  @protected
  Object? failureToShow(ApiFailure failure) {
    if (failure is! ApiValidation) return failure;
    final known = <String, String>{};
    final others = <String>[];
    for (final MapEntry(key: name, value: messages)
        in failure.fieldErrors.entries) {
      if (messages.isEmpty) continue;
      if (fieldNames.contains(name)) {
        known[name] = messages.join('\n');
      } else {
        others.addAll(messages);
      }
    }
    _fieldErrors = known;
    if (others.isEmpty) return known.isEmpty ? failure : null;
    return ApiValidation(message: others.join('\n'), fieldErrors: const {});
  }

  /// Runs every field's check, and brings the first that fails into view.
  bool _check() {
    final invalid = formKey.currentState?.validateGranularly() ?? const {};
    if (invalid.isEmpty) return true;
    Scrollable.ensureVisible(
      invalid.first.context,
      alignment: 0.2,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 200),
    );
    return false;
  }
}

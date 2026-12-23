import 'package:dgte_degrees/features/account/data/account.dart';
import 'package:dgte_degrees/features/account/data/account_controller.dart';
import 'package:dgte_degrees/features/account/data/account_provider.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Loads the account for a form that starts from it. Once shown, the form stays through a
/// refresh, even one that fails, so nothing typed is lost.
class SignedInPage extends ConsumerWidget {
  const SignedInPage({required this.title, required this.builder, super.key});

  final String title;
  final Widget Function(Account account) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(accountProvider);
    final customer = account.value;
    if (customer != null) return builder(customer);
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: AsyncValueView(
        value: account,
        onRetry: () => ref.invalidate(accountControllerProvider),
        data: (_) => const SizedBox.shrink(),
      ),
    );
  }
}

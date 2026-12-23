import 'package:dgte_degrees/features/account/data/account.dart';
import 'package:dgte_degrees/shared/widgets/large_heading.dart';
import 'package:material_ui/material_ui.dart';

/// Whose [account] it is: their initials, name and email.
class AccountHeader extends StatelessWidget {
  const AccountHeader({required this.account, super.key});

  final Account account;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final initials = [
      for (final name in [account.firstName, account.lastName])
        if (name.trim().isNotEmpty) name.trim().characters.first.toUpperCase(),
    ].join();
    return Row(
      children: [
        ExcludeSemantics(
          child: CircleAvatar(
            radius: 32,
            backgroundColor: scheme.primary,
            foregroundColor: scheme.onPrimary,
            child: LargeHeading(
              child: Text(
                initials,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: scheme.onPrimary,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(
                  account.fullName,
                  style: theme.textTheme.headlineSmall,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                account.email,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:dgte_degrees/app/theme/app_palette.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/forms/form_submission.dart';
import 'package:material_ui/material_ui.dart';

/// Five stars to rate with, and what the number picked means. The field `rating` of [form].
class StarPicker extends StatelessWidget {
  const StarPicker({required this.form, required this.onPicked, super.key});

  final FormSubmission form;
  final ValueChanged<int> onPicked;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final gold = AppPalette.of(context).gold;
    return FormField<int>(
      validator: (stars) =>
          form.serverError('rating') ??
          (stars == null ? l10n.reviewStarsRequired : null),
      autovalidateMode: AutovalidateMode.onUserInteractionIfError,
      builder: (field) {
        final picked = field.value ?? 0;
        final error = field.errorText;
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var stars = 1; stars <= 5; stars++)
                  Semantics(
                    inMutuallyExclusiveGroup: true,
                    selected: stars == picked,
                    child: IconButton(
                      onPressed: () {
                        form.edited('rating');
                        field.didChange(stars);
                        onPicked(stars);
                      },
                      tooltip: l10n.reviewStars(stars),
                      iconSize: 36,
                      color: gold,
                      icon: Icon(
                        stars <= picked ? Icons.star : Icons.star_border,
                      ),
                    ),
                  ),
              ],
            ),
            Semantics(
              liveRegion: true,
              child: Text(
                error ??
                    switch (picked) {
                      1 => l10n.reviewWord1,
                      2 => l10n.reviewWord2,
                      3 => l10n.reviewWord3,
                      4 => l10n.reviewWord4,
                      5 => l10n.reviewWord5,
                      _ => '',
                    },
                textAlign: TextAlign.center,
                style: error == null
                    ? theme.textTheme.titleMedium
                    : theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.error,
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}

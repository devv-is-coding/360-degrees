import 'package:dgte_degrees/features/catalog/data/listing_review.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_section.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// What customers said about a listing, newest first.
class ListingReviews extends StatelessWidget {
  const ListingReviews({required this.reviews, super.key});

  final List<ListingReview> reviews;

  @override
  Widget build(BuildContext context) => ListingSection(
    title: AppLocalizations.of(context).listingReviews,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final review in reviews)
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: _Review(review: review),
          ),
      ],
    ),
  );
}

class _Review extends StatelessWidget {
  const _Review({required this.review});

  final ListingReview review;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final title = review.title;
    final content = review.content;
    final written = review.createdAt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: l10n.listingStars(review.rating),
          excludeSemantics: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var star = 1; star <= 5; star++)
                Icon(
                  star <= review.rating ? Icons.star : Icons.star_border,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        if (title != null && title.isNotEmpty)
          Text(title, style: text.titleSmall),
        if (content != null && content.isNotEmpty) Text(content),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(review.customerName, style: text.labelLarge),
            if (written != null)
              Text(
                DateFormat(
                  'd MMM y',
                  Localizations.localeOf(context).toString(),
                ).format(written.toLocal()),
                style: text.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

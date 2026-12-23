import 'package:dgte_degrees/features/catalog/presentation/listing_stock.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// How counting [stock] is going: a bar while it loads, a way to try again when it failed, and
/// nothing otherwise.
class StockProgress extends StatelessWidget {
  const StockProgress({required this.stock, super.key});

  final ListingStock stock;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final answer = stock.answer;
    if (answer == null) return const SizedBox.shrink();
    if (answer.isLoading) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: LinearProgressIndicator(semanticsLabel: l10n.loading),
      );
    }
    if (!answer.hasError) return const SizedBox.shrink();
    return Wrap(
      spacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(l10n.listingAvailabilityFailed),
        TextButton(onPressed: stock.refresh, child: Text(l10n.retry)),
      ],
    );
  }
}

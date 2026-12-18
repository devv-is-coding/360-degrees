import 'dart:math' as math;

import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/core/time/today_provider.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/features/catalog/presentation/listing_dates.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Lets the customer change [query]'s filters, with prices in whole [currency] units. Returns
/// the new query, or null when they close it without applying.
Future<ListingQuery?> showListingFilters(
  BuildContext context, {
  required ListingQuery query,
  required String currency,
}) => showModalBottomSheet<ListingQuery>(
  context: context,
  isScrollControlled: true,
  useRootNavigator: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (context) => ListingFiltersSheet(query: query, currency: currency),
);

/// The filters of [query]: price, and for tours a place and departure dates.
class ListingFiltersSheet extends ConsumerStatefulWidget {
  const ListingFiltersSheet({
    required this.query,
    required this.currency,
    super.key,
  });

  final ListingQuery query;
  final String currency;

  @override
  ConsumerState<ListingFiltersSheet> createState() =>
      _ListingFiltersSheetState();
}

class _ListingFiltersSheetState extends ConsumerState<ListingFiltersSheet> {
  late final NumberFormat _format = NumberFormat.simpleCurrency(
    name: widget.currency,
  );

  /// How many minor units make one, e.g. 100 centavos to the peso.
  late final int _minorPerUnit = math
      .pow(10, _format.decimalDigits ?? 2)
      .toInt();
  late final TextEditingController _min = TextEditingController(
    text: _units(widget.query.minPrice),
  );
  late final TextEditingController _max = TextEditingController(
    text: _units(widget.query.maxPrice),
  );
  late final TextEditingController _place = TextEditingController(
    text: widget.query.locality,
  );
  late CalendarDate? _from = widget.query.departsFrom;
  late CalendarDate? _to = widget.query.departsTo;
  bool _wrongOrder = false;

  String _units(int? minor) => minor == null ? '' : '${minor ~/ _minorPerUnit}';

  int? _minor(TextEditingController field) {
    final units = int.tryParse(field.text);
    return units == null ? null : units * _minorPerUnit;
  }

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    _place.dispose();
    super.dispose();
  }

  void _apply() {
    final min = _minor(_min);
    final max = _minor(_max);
    if (min != null && max != null && max < min) {
      setState(() => _wrongOrder = true);
      return;
    }
    final place = _place.text.trim();
    Navigator.pop(
      context,
      widget.query.copyWith(
        minPrice: min,
        maxPrice: max,
        locality: place.isEmpty ? null : place,
        departsFrom: _from,
        departsTo: _to,
      ),
    );
  }

  Future<void> _pickDates() async {
    final today = ref.read(todayProvider);
    final from = _from;
    final to = _to;
    final first = localDay(today);
    final picked = await showDateRangePicker(
      context: context,
      currentDate: first,
      firstDate: first,
      lastDate: localDay(today.addDays(730)),
      initialDateRange: from == null || to == null || from.isBefore(today)
          ? null
          : DateTimeRange(start: localDay(from), end: localDay(to)),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _from = CalendarDate.fromDateTime(picked.start);
      _to = CalendarDate.fromDateTime(picked.end);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final from = _from;
    return SingleChildScrollView(
      // Above the keyboard while it is open.
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.catalogFilters,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          _PriceField(
            controller: _min,
            label: l10n.catalogMinPrice,
            symbol: _format.currencySymbol,
          ),
          const SizedBox(height: 16),
          _PriceField(
            controller: _max,
            label: l10n.catalogMaxPrice,
            symbol: _format.currencySymbol,
            error: _wrongOrder ? l10n.catalogPriceOrder : null,
          ),
          if (widget.query.coversTours) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _place,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.catalogPlace,
                helperText: l10n.catalogPlaceHelp,
                helperMaxLines: 3,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _pickDates,
              icon: const Icon(Icons.calendar_today_outlined),
              label: Text(
                from == null
                    ? l10n.catalogDeparture
                    : formatTripDates(
                        from,
                        _to,
                        Localizations.localeOf(context).toString(),
                      ),
              ),
            ),
            if (from != null)
              TextButton(
                onPressed: () => setState(() => _from = _to = null),
                child: Text(l10n.catalogClearDates),
              ),
          ],
          const SizedBox(height: 24),
          FilledButton(onPressed: _apply, child: Text(l10n.catalogShowResults)),
          if (widget.query.filterCount > 0)
            TextButton(
              onPressed: () =>
                  Navigator.pop(context, widget.query.withoutFilters()),
              child: Text(l10n.catalogClearFilters),
            ),
        ],
      ),
    );
  }
}

class _PriceField extends StatelessWidget {
  const _PriceField({
    required this.controller,
    required this.label,
    required this.symbol,
    this.error,
  });

  final TextEditingController controller;
  final String label;
  final String symbol;
  final String? error;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: TextInputType.number,
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(9),
    ],
    decoration: InputDecoration(
      labelText: label,
      prefixText: '$symbol ',
      errorText: error,
      errorMaxLines: 3,
      border: const OutlineInputBorder(),
    ),
  );
}

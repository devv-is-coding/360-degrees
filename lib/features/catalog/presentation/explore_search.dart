import 'package:dgte_degrees/app/theme/agency_look.dart';
import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Looks for listings by name, and tours by the places they stop at too, with the button for the
/// filters at its end. It shows the words [query] looks for.
class ExploreSearch extends StatefulWidget {
  const ExploreSearch({
    required this.query,
    required this.onSearch,
    required this.onFilter,
    super.key,
  });

  final ListingQuery query;

  /// Gets the words to look for, or null for none.
  final ValueChanged<String?> onSearch;
  final VoidCallback onFilter;

  @override
  State<ExploreSearch> createState() => _ExploreSearchState();
}

class _ExploreSearchState extends State<ExploreSearch> {
  late final _words = TextEditingController(text: widget.query.search);

  @override
  void didUpdateWidget(ExploreSearch oldWidget) {
    super.didUpdateWidget(oldWidget);
    final words = widget.query.search ?? '';
    if ((oldWidget.query.search ?? '') != words) _words.text = words;
  }

  @override
  void dispose() {
    _words.dispose();
    super.dispose();
  }

  void _search(String text) {
    final words = text.trim();
    widget.onSearch(words.isEmpty ? null : words);
  }

  void _clear() {
    _words.clear();
    if (widget.query.search != null) widget.onSearch(null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final filters = widget.query.filterCount;
    return Material(
      color: scheme.surfaceContainerLow,
      shape: appButtonShape.copyWith(
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          children: [
            const SizedBox(width: 12),
            ExcludeSemantics(
              child: Icon(Icons.search, color: scheme.onSurfaceVariant),
            ),
            Expanded(
              child: TextField(
                controller: _words,
                onSubmitted: _search,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(ListingQuery.maxSearch),
                ],
                textInputAction: TextInputAction.search,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  hintText: l10n.exploreSearch,
                  hintStyle: TextStyle(color: scheme.onSurfaceVariant),
                  filled: false,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
            ListenableBuilder(
              listenable: _words,
              builder: (context, _) => _words.text.isEmpty
                  ? const SizedBox.shrink()
                  : IconButton(
                      onPressed: _clear,
                      tooltip: l10n.exploreSearchClear,
                      icon: const Icon(Icons.close),
                    ),
            ),
            IconButton(
              onPressed: widget.onFilter,
              tooltip: l10n.catalogFilters,
              style: IconButton.styleFrom(
                fixedSize: const Size.square(48),
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
              ),
              icon: Badge.count(
                count: filters,
                isLabelVisible: filters > 0,
                backgroundColor: scheme.onPrimary,
                textColor: scheme.primary,
                child: const Icon(Icons.tune),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

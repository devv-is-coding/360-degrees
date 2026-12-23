import 'package:dgte_degrees/features/catalog/data/listing_query.dart';
import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Looks for tours by the places they stop at, with the button for the other filters at its
/// end. It shows the place [query] looks for, whichever way that was set.
class ExploreSearch extends StatefulWidget {
  const ExploreSearch({
    required this.query,
    required this.onSearch,
    required this.onFilter,
    super.key,
  });

  final ListingQuery query;

  /// Gets the place to look for, or null for none.
  final ValueChanged<String?> onSearch;
  final VoidCallback onFilter;

  @override
  State<ExploreSearch> createState() => _ExploreSearchState();
}

class _ExploreSearchState extends State<ExploreSearch> {
  late final _place = TextEditingController(text: widget.query.locality);

  @override
  void didUpdateWidget(ExploreSearch oldWidget) {
    super.didUpdateWidget(oldWidget);
    final place = widget.query.locality ?? '';
    if ((oldWidget.query.locality ?? '') != place) _place.text = place;
  }

  @override
  void dispose() {
    _place.dispose();
    super.dispose();
  }

  void _search(String text) {
    final place = text.trim();
    widget.onSearch(place.isEmpty ? null : place);
  }

  void _clear() {
    _place.clear();
    if (widget.query.locality != null) widget.onSearch(null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final filters = widget.query.filterCount;
    return Material(
      color: scheme.surfaceContainerLow,
      shape: StadiumBorder(side: BorderSide(color: scheme.outlineVariant)),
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
                controller: _place,
                onSubmitted: _search,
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
              listenable: _place,
              builder: (context, _) => _place.text.isEmpty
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

import 'package:dgte_degrees/l10n/app_localizations.dart';
import 'package:dgte_degrees/shared/paging/paged_feed.dart';
import 'package:dgte_degrees/shared/widgets/async_value_view.dart';
import 'package:dgte_degrees/shared/widgets/content_width.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// A [PagedFeed] as a screen's scrolling list, under its [headers]: pulled down to refresh,
/// loading more as the customer nears the end.
class PagedFeedView<T> extends StatelessWidget {
  const PagedFeedView({
    required this.feed,
    required this.onRefresh,
    required this.onRetry,
    required this.onLoadMore,
    required this.itemBuilder,
    required this.empty,
    this.headers = const [],
    this.listKey,
    this.footer,
    this.clip = Clip.hardEdge,
    super.key,
  });

  final AsyncValue<PagedFeed<T>> feed;

  /// Reads the list again, and fails when that fails.
  final Future<void> Function() onRefresh;

  /// Reads the list again after it could not be read at all.
  final VoidCallback onRetry;
  final VoidCallback onLoadMore;
  final Widget Function(T item) itemBuilder;

  /// Shown when there is nothing to list.
  final Widget empty;

  /// Slivers above the list.
  final List<Widget> headers;

  /// Below the whole list, once there is no more to load.
  final Widget? footer;

  /// [Clip.none] lets a header show above the list, behind the status bar.
  final Clip clip;

  /// A new one starts the list at the top again.
  final Key? listKey;

  bool _loadMoreNear(ScrollMetrics metrics, int depth) {
    final loaded = feed.value;
    // After a failure the customer decides when to try again.
    if (depth == 0 &&
        metrics.axis == Axis.vertical &&
        metrics.extentAfter < 600 &&
        loaded != null &&
        loaded.moreFailure == null) {
      onLoadMore();
    }
    return false;
  }

  Future<void> _refresh(BuildContext context) async {
    try {
      await onRefresh();
    } on Object catch (error) {
      if (!context.mounted) return;
      // Without a list, the failure shows in its place.
      if (feed.value?.items.isEmpty ?? true) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AsyncValueView.failureMessage(error, AppLocalizations.of(context)),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => RefreshIndicator(
    onRefresh: () => _refresh(context),
    // The second listener is for a list too short to scroll, which never reports one.
    child: NotificationListener<ScrollUpdateNotification>(
      onNotification: (n) => _loadMoreNear(n.metrics, n.depth),
      child: NotificationListener<ScrollMetricsNotification>(
        onNotification: (n) => _loadMoreNear(n.metrics, n.depth),
        child: CustomScrollView(
          key: listKey,
          clipBehavior: clip,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            ...headers,
            // A list that loaded stays when loading it again fails.
            if (feed.value case final value? when value.items.isNotEmpty) ...[
              SliverList.builder(
                itemCount: value.items.length,
                itemBuilder: (context, index) {
                  final item = value.items[index];
                  return ContentWidth(
                    key: ValueKey(value.idOf(item)),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: itemBuilder(item),
                    ),
                  );
                },
              ),
              SliverToBoxAdapter(
                child: _More(feed: value, onRetry: onLoadMore),
              ),
              if (footer case final footer? when value.next == null)
                SliverToBoxAdapter(child: footer),
            ] else
              SliverFillRemaining(
                hasScrollBody: false,
                child: AsyncValueView(
                  value: feed,
                  onRetry: onRetry,
                  data: (feed) => feed.next == null
                      ? empty
                      : Center(
                          child: _More(feed: feed, onRetry: onLoadMore),
                        ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

/// Below the list: a spinner while more loads, or why it did not with a retry button.
class _More extends StatelessWidget {
  const _More({required this.feed, required this.onRetry});

  final PagedFeed<Object?> feed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final failure = feed.moreFailure;
    if (failure != null) {
      return ContentWidth(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              Text(
                AsyncValueView.failureMessage(failure, l10n),
                textAlign: TextAlign.center,
              ),
              TextButton(onPressed: onRetry, child: Text(l10n.retry)),
            ],
          ),
        ),
      );
    }
    if (feed.next == null) return const SizedBox(height: 8);
    // Room for the spinner is kept while there is more, so the list does not jump.
    return SizedBox(
      height: 72,
      child: feed.loadingMore
          ? Center(
              child: CircularProgressIndicator(semanticsLabel: l10n.loading),
            )
          : null,
    );
  }
}

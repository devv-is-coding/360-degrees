import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dgte_degrees/shared/paging/paged_feed.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// A provider's list that loads page by page. Its `build` gives the first page.
mixin PagedNotifier<T> on AnyNotifier<AsyncValue<PagedFeed<T>>, PagedFeed<T>> {
  /// Asks for the page at [next].
  @protected
  Future<ApiPage<T>> fetchMore(Uri next);

  /// Loads the next page, if there is one and nothing is loading already.
  Future<void> loadMore() async {
    final feed = state.value;
    final next = feed?.next;
    if (feed == null || next == null || feed.loadingMore || state.isLoading) {
      return;
    }
    final loading = feed.asLoadingMore();
    state = AsyncData(loading);
    PagedFeed<T> result;
    try {
      result = loading.withPage(await fetchMore(next));
    } on ApiFailure catch (failure) {
      result = loading.withFailure(failure);
    }
    // Left the screen, or refreshed meanwhile: the new list must not get the old one's page.
    if (!ref.mounted || state.isLoading || !identical(state.value, loading)) {
      return;
    }
    state = AsyncData(result);
  }
}

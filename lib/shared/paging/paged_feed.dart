import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:flutter/foundation.dart';

/// The part of a list loaded so far, and how loading more is going. [idOf] tells its items
/// apart.
@immutable
class PagedFeed<T> {
  const PagedFeed({
    required this.idOf,
    this.items = const [],
    this.next,
    this.loadingMore = false,
    this.moreFailure,
    this.meta = const {},
  });

  final Object Function(T item) idOf;
  final List<T> items;

  /// The next page; null once everything is loaded.
  final Uri? next;
  final bool loadingMore;

  /// Why the last try to load more failed; null when it did not.
  final ApiFailure? moreFailure;

  /// What the last page said about the whole list ([ApiPage.meta]).
  final Map<String, Object?> meta;

  PagedFeed<T> asLoadingMore() => PagedFeed(
    idOf: idOf,
    items: items,
    next: next,
    loadingMore: true,
    meta: meta,
  );

  PagedFeed<T> withFailure(ApiFailure failure) => PagedFeed(
    idOf: idOf,
    items: items,
    next: next,
    moreFailure: failure,
    meta: meta,
  );

  PagedFeed<T> withMeta(Map<String, Object?> meta) => PagedFeed(
    idOf: idOf,
    items: items,
    next: next,
    loadingMore: loadingMore,
    moreFailure: moreFailure,
    meta: meta,
  );

  /// Only the items that pass [test]; the rest of the pages can still bring more.
  PagedFeed<T> where(bool Function(T item) test) => PagedFeed(
    idOf: idOf,
    items: [...items.where(test)],
    next: next,
    loadingMore: loadingMore,
    moreFailure: moreFailure,
    meta: meta,
  );

  bool has(T item) => items.any((other) => idOf(other) == idOf(item));

  /// With [item] in the place of the one it is a newer copy of. A page still loading is let go:
  /// it belongs to the list as it was.
  PagedFeed<T> replacing(T item) => PagedFeed(
    idOf: idOf,
    items: [
      for (final other in items) idOf(other) == idOf(item) ? item : other,
    ],
    next: next,
    moreFailure: moreFailure,
    meta: meta,
  );

  /// With [page] at the end. An item added meanwhile pushes others onto the next page, so one
  /// already here is not added again.
  PagedFeed<T> withPage(ApiPage<T> page) {
    final known = {for (final item in items) idOf(item)};
    return PagedFeed(
      idOf: idOf,
      items: [...items, ...page.items.where((item) => known.add(idOf(item)))],
      next: page.next,
      meta: page.meta,
    );
  }
}

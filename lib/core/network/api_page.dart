import 'package:flutter/foundation.dart';

/// One page of a list (docs/API.md, *Lists*). Load more with [ApiClient.getPage] on [next]
/// until it is null. Named `ApiPage` because Flutter's navigator already has a `Page`.
@immutable
class ApiPage<T> {
  const ApiPage({
    required this.items,
    required this.next,
    required this.total,
    required this.meta,
  });

  final List<T> items;

  /// The next page's absolute URL, with the list's filters; null on the last page.
  final Uri? next;

  /// `meta.total`, the number of records in the whole list.
  final int total;

  /// The whole `meta` object, for list-specific counts such as `unread_count`.
  final Map<String, Object?> meta;
}

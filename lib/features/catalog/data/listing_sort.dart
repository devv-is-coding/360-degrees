/// How `GET listings` can be ordered (docs/API.md, *Catalog*).
enum ListingSort {
  newest('newest'),
  priceLow('price'),
  priceHigh('-price'),
  rating('rating'),
  name('name'),
  departure('departure');

  const ListingSort(this.apiName);

  /// The value the API's `sort` takes.
  final String apiName;
}

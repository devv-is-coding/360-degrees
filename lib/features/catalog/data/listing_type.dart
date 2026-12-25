/// What a listing sells (docs/API.md, *Catalog*). A type the app does not know reads as
/// [unknown].
enum ListingType {
  tour,
  visa,
  hotel,
  unknown;

  /// Whether listings of this kind have pictures. A visa has none: it shows its colour and
  /// icon instead, and none is ever loaded for it.
  bool get hasPhotos => this != visa;
}

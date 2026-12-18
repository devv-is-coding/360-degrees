/// How an option is counted (docs/API.md, *Catalog*): [capacity] in seats on a tour,
/// [nightly] in rooms a night, [unlimited] not at all. One the app does not know reads as
/// [unknown].
enum OptionAvailability { capacity, nightly, unlimited, unknown }

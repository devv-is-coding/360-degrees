/// What a listing's media item is (docs/API.md, `GET listings/{slug}`, `media`). A type the app
/// does not know reads as [unknown].
enum MediaType { image, video, document, unknown }

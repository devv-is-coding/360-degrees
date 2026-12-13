# Riverpod, dio and freezed, with generated code committed

The whole app uses Riverpod 3 (with riverpod_generator) for state, dio for HTTP and freezed with json_serializable for the API's models. They were chosen together because they give compile-checked providers that are easy to fake in tests, one place for the API's cross-cutting rules (bearer token, `401`, `429` `Retry-After`, `Idempotency-Key`), and immutable models written field by field from `docs/API.md`. dio stays behind our own `ApiClient`, so screens never see it and it can be swapped without touching them.

The generated `*.g.dart` and `*.freezed.dart` files are committed. Builds and CI never depend on running the generator first, and reviews show exactly what changed in the generated code; CI checks that the committed files match `build_runner` output.

## Considered Options

- **Bloc / Provider** for state: Bloc needs more code per screen; the Provider author recommends Riverpod.
- **http** or **retrofit**: http means writing every interceptor by hand; retrofit adds a second generator and less control over error mapping.
- **Generated files not committed**: cleaner diffs, but slower and more fragile CI, and builds that break when the generator's output changes.
- **Hand-written models**: about 40 models' JSON, equality and copy code to keep correct by hand.

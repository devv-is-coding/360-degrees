# Landing page built with Flutter web, compiled to WebAssembly

The web landing page, which brings visitors to install the app, is a second entry point of this Flutter project (`lib/main_landing.dart`), not a separate static site. It reuses the app's own API layer, app config, branding, money and date handling, and its strings live in the same localization files, so the page and the app can't drift apart: when the agency changes its colours, name, contacts or plan in the console, both follow.

It is built with `flutter build web --wasm`. Measured on the first load in Chrome, before any listing photo: about 2.2 MB with WebAssembly against about 2.5 MB with the JavaScript (CanvasKit) build. The WebAssembly loader falls back to the JavaScript build in browsers without WasmGC, so no visitor is left out.

## Considered Options

- **A static HTML page** (hand-written or a static site generator): a first load of about 100 KB and full search indexing, but the app-config, listing and money parsing would be written a second time in JavaScript, and kept in step with the app by hand.
- **Flutter web compiled to JavaScript**: works in every browser, but about 300 KB heavier than WebAssembly on the first load.

## Consequences

- The first load is much heavier than a static page's. To soften it: an inline splash in `web/index.html`, in the built-in 360 Degrees colours, shows at once and is removed on Flutter's first frame; the fonts are bundled static weights cut to Latin, DM Sans in three weights and Fraunces in one (about 125 KB together, about 70 KB compressed); photos are requested at the size they are shown.
- The page draws to a canvas, so search engines see little of it. The title, meta description, share tags and a `<noscript>` text in `web/index.html` carry what they index.
- Built-in branding (the 360 Degrees logo and its colours) shows until app-config loads, and whenever it can't load, so the page never looks broken while the API is down.
- The web build in CI is the landing page, not the customer app. The customer app runs on Android and iOS only.

# Free-forever services only

Every service the app and its landing page depend on must be free forever and need no card: anything paid needs the project owner's explicit yes. So the choices are:

- **Web landing page:** Cloudflare Pages, free plan (unlimited bandwidth and requests), deployed from CI with a deploy token kept as a GitHub secret.
- **Map tiles:** OpenStreetMap through flutter_map, with attribution and the app's own User-Agent, as its tile policy asks. The tile source is one setting, so it can be swapped.
- **AI assistant:** Firebase AI Logic with the Gemini Developer API on the free Spark plan, protected by App Check so only the real app can call it.
- **Crash reports:** Firebase Crashlytics, free on the Spark plan.

## Considered Options

- **Firebase Hosting** for the landing page: free, but only 360 MB a day of transfer, about 100 to 150 visits of a Flutter web page.
- **GitHub Pages**: free only while the repository stays public.
- **Google Maps** and **Vertex AI**: both need a billing account with a card.

## Consequences

- Free tiers have limits (assistant rate limits, OSM's fair use). The assistant's quota and data terms are checked again before it is built.
- Store accounts are not free (Google Play once, Apple yearly). Publishing waits for the owner's decision.

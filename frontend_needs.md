# What the frontend needs from the backend

Plain requests from the app and its web landing page to the `tenant-platform` backend. When one is done, remove it here, and update the app to use it.

- Add the agency's Messenger link, office address and opening hours to the contacts in app-config, each null when not set and editable in the console like the email and phone, so the landing page and the app can show them without a new release; until then they are built into the app.
- Say in API.md's listing section that `from_price`, `summary` and `image_url` can be null (a listing with no active option, no description or no featured picture), as the backend already sends them.
- Add the year the agency opened to app-config (nullable, editable in the console), so the landing page's "Since 2004" comes from the agency instead of being built into the app.
- Let browsers remember the answer to their permission check for the `X-App-Key` header for a day (`max_age` in the CORS settings, now 0), because the landing page otherwise asks the API twice for everything, which makes it slower.

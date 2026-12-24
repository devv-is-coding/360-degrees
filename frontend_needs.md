# What the frontend needs from the backend

Plain requests from the app and its web landing page to the `tenant-platform` backend. When one is done, remove it here, and update the app to use it.

- Add the agency's Messenger link, office address and opening hours to the contacts in app-config, each null when not set and editable in the console like the email and phone, so the landing page and the app can show them without a new release; until then they are built into the app.
- Say in API.md's listing section that `from_price`, `summary` and `image_url` can be null (a listing with no active option, no description or no featured picture), as the backend already sends them.
- Add the year the agency opened to app-config (nullable, editable in the console), so the landing page's "Since 2004" comes from the agency instead of being built into the app.
- Let browsers remember the answer to their permission check for the `X-App-Key` header for a day (`max_age` in the CORS settings, now 0), because the landing page otherwise asks the API twice for everything, which makes it slower.
- Send each booking line's listing slug and featured picture (`image_url`, null when there is none), so My bookings can show the trip's photo and open its page.
- Send a tour's departure and return dates on its booking lines, so a booked tour can show its dates and how many days are left, as a hotel stay already does.
- Add a list of the agency's destinations (name, picture, number of trips), so Explore can show places to pick from.
- Let customers search listings by name as well as by place, because `GET listings` now only searches the places of tours.
- Say in API.md which date a fixed-capacity option on a listing that is not a tour needs when it is booked, or stop asking for one, because the app can't book those options today.
- Say on each booking whether the customer already reviewed it, so the app can hide "Leave a review" after a reinstall or on another phone; today it only finds out when the API refuses the second review.
- Send the name of the AI model to use with `GET assistant/context`, so the assistant can move to a new model when Google retires the old one, without a new release of the app.

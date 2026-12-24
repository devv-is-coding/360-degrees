# What the frontend needs from the backend

Plain requests from the app and its web landing page to the `tenant-platform` backend. When one is done, remove it here, and update the app to use it.

- Refuse a booking with more adults or kids than the listing's `max_adults` or `max_kids` allow, because only the app checks this today, so any other caller can book too many people.
- Give "already checked in at this stop" its own answer on `POST check-ins`, for example a success with the first check-in's time, because today it comes as the same `errors.qr` as a bad code, so after a lost answer the app can't tell the customer that they are checked in.
- Say on `GET bookings/{reference}` which tour stops and which hotel stays are checked in, because one `fulfilment_status` covers the whole booking, so on a trip with a tour and a hotel the app can't show that the hotel has scanned the code once the customer checked in on the tour.
- Fix `GET listings/{slug}/availability` for tours outside production: it answers a 500 error (`tourDepartureOf` in `AvailabilityService` loads the option's listing lazily, which is switched off there), so tours can't be tested against the local backend. The live server is not affected.

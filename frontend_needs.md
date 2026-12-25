# What the frontend needs from the backend

Plain requests from the app and its web landing page to the `tenant-platform` backend. When one is done, remove it here, and update the app to use it.

- **The live server breaks when a few requests arrive together.** With two visitors opening the landing page at the same moment, about 1 in 4 of its requests is answered `500` with `{"message": "Server Error"}` (14 of 61 on 2026-12-25), on `GET listings` and `GET listings/{slug}`. With one visitor at a time it is rare, but it happened once. The live log should name the cause; the database's limit on open connections is the first thing to look at. The app and the page now ask again up to twice, which hides most of these but not all.
- **A way to erase a deleted customer's details.** Deleting an account only marks it as deleted: the name, email, phone number and booking answers stay, and nothing in the console removes them. The privacy policy at `/privacy` tells customers they can ask the agency to erase them, so staff need a way to do it: blank the personal details, and keep only the booking and payment figures the business must keep.

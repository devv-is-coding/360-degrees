# Sign in through the API first, with Firebase alongside

Customers sign up with `POST auth/register` and sign in with email and password through `POST auth/login`. The app then also signs in to Firebase with the same email and password, which the backend keeps in step. Google sign-in goes through the Firebase SDK and then `POST auth/firebase`. The API token is what the app uses for every API call; the Firebase session exists only for what needs the customer signed in to Firebase: chat messages in Firestore, and email changes.

We chose this because sign-up must go through the API anyway (it collects the customer's names and enforces the strong-password rule), and `auth/login` keeps working when Firebase is down, so customers can still sign in and see their bookings. A Firebase sign-in that fails while the API sign-in succeeded leaves the app usable, with only chat and email changes unavailable until Firebase is reached.

## Considered Options

- **Firebase SDK for every sign-in, then `auth/firebase`**: one path, but every sign-in fails whenever Firebase is down, and sign-up would still need `auth/register` for the names.

# 360 Degrees Travel & Tours

The customer app of 360 Degrees Travel & Tours, a travel agency in Dumaguete. Customers browse the agency's tours, hotel stays and visa services, book and pay, follow their bookings, chat with the agency and check in on their trips.

The app runs on Android and iOS. The web build is a landing page for the agency: it promotes the app and links to the stores, with no sign-in and no booking.

It talks only to the agency's own REST API, on the travel-agency platform (the `tenant-platform` repository), and uses the platform's shared Firebase project for sign-in, chat messages and the AI assistant.

> **Status:** groundwork. The app is still Flutter's starter screen. The API layer, app shell and features are built next, phase by phase.

## Identity

| | |
| --- | --- |
| Store name | 360 Degrees Travel & Tours |
| Name under the icon | 360 Degrees |
| Android application id, iOS bundle id | `world.devvtravels.dumaguete` |
| Agency API | `https://dumaguete.devv-travels.world/api/v1/` (live), `http://dumaguete.localhost:8000/api/v1/` (local Docker stack) |

## Getting started

Requirements: Flutter 3.44.5 (stable, Dart 3.12.2), the Android SDK, and an emulator or Android phone. iOS builds need a Mac: here they run in CI only.

```sh
flutter pub get
flutter devices
flutter run -d <device-id>
```

Development uses the backend's local Docker stack (the `tenant-platform` repository) first, and the live API later: see [ADR 0003](docs/adr/0003-local-docker-backend-first.md).

### The API contract

`docs/API.md` describes every endpoint, field and error code the app uses, and is the source of truth for them. It is a copy of `API.md` from the `tenant-platform` repository, kept local and never committed ([ADR 0005](docs/adr/0005-api-contract-kept-local.md)). After a fresh clone, copy it into `docs/`, then check it still matches the backend's:

```sh
bash tool/check_api_contract.sh            # expects ../tenant-platform next to this repository
bash tool/check_api_contract.sh <path>     # or pass the tenant-platform path
```

## Checks

The same script runs locally and in CI: generated code is current, formatting, analysis and the full test suite.

```sh
bash .github/scripts/flutter-checks.sh
```

Run the checks a change needs, as `.ai/rules/github.md` (*Checks for Flutter code changes*) describes: none for documentation-only work, and `flutter run` on a device when what the app shows or does changes.

## How the project is run

- **Rules:** [CLAUDE.md](CLAUDE.md), [.ai/rules/flutter.md](.ai/rules/flutter.md) (structure, conventions, packages, speed, tests, Flutter CLI) and [.ai/rules/github.md](.ai/rules/github.md) (commits, branches, pull requests, checks). CI enforces the commit, pull request title and check rules.
- **Domain language:** [GLOSSARY.md](GLOSSARY.md). Use its terms in code, tests and messages.
- **Decisions:** [docs/adr/](docs/adr/), one short record per decision that is hard to reverse.
- **Branches:** every change goes to a sub-branch off `main` and reaches `main` through a pull request. Commits follow Conventional Commits, each with a detailed body.
- **Dependencies:** Dependabot opens weekly update pull requests for Dart packages and GitHub Actions.
- **Services:** free-forever services only, no card; anything paid needs the owner's yes ([ADR 0004](docs/adr/0004-free-forever-services.md)).

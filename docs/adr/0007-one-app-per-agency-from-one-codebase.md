# One app per agency, from one codebase and one folder each

The platform serves several travel agencies. Each gets its own app (its own name, icon, app id, signing key and download) and its own landing page, all built from this one project. What is one agency's own is in `agencies/<agency>/`: settings, logo and fonts. `dart run tool/agency.dart use <agency>` checks that folder and writes it into the files that cannot read it by themselves: generated Dart constants, the Android and iOS projects, the web page and the icons. Those files are committed, with the first agency (360 Degrees, in Dumaguete) in use, and CI fails when they are not what the folder says.

The console's name, logo and two main colours (`GET app-config`) still win at runtime, as before; the folder holds the rest of the look and what shows until the console's have loaded. Features are never set here: they come from the agency's plan.

## Considered Options

- **One app where the customer picks the agency**: one release to look after, but no agency would have an app of its own, and an account belongs to a single agency anyway.
- **Flutter flavors**: Flutter's own way, but not for the web, which is half of this; iOS needs a scheme for each one, made in Xcode on a Mac; and names, colours and texts would still need a place of their own.
- **Everything from the console at runtime**: no new version for a new colour, but the backend holds two colours only, and an app's id, icon, name and fonts are fixed when it is built.

## Consequences

- An app id can never change once customers have the app. The first agency keeps `world.devvtravels.dumaguete`; others follow with their town.
- Building another agency's app changes files in the working copy; `use dumaguete` brings them back.
- All agencies share one version number and one Firebase project; each has its own app in it.
- iOS is written as well, but has only been built for the first agency.

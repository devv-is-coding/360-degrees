# GitHub

Applies to every commit, branch, push and pull request in this Flutter project, not only to files under `.github/`. Follow every rule in this file strictly, without exceptions, unless the user explicitly overrides a rule for a specific case.

## Commit messages follow Conventional Commits

- Format `<type>(<scope>): <short description>`, e.g. `feat(auth): add google sign-in`, `fix(profile): prevent overflow on small screens`.
- Types:
  - `feat`: new feature (screen, widget, flow)
  - `fix`: bug fix
  - `refactor`: restructuring, no behavior change
  - `style`: formatting, theme or UI-only changes with no logic change
  - `docs`: documentation, README, rule files
  - `test`: unit, widget or integration tests
  - `perf`: performance (rebuilds, jank, list or image loading, startup time)
  - `build`: build system and dependencies: `pubspec.yaml`/`pubspec.lock`, Gradle, CocoaPods/Podfile, flavors, `build_runner`/code generation, app icons and splash setup
  - `ci`: GitHub Actions and other CI configuration
  - `chore`: general maintenance
  - `revert`: reverts an earlier commit
- Scope: use the feature folder name under `lib/features/` (`auth`, `profile`, `teams`), or an app-wide area (`app`, `core`, `theme`, `router`, `deps`, `android`, `ios`, `web`). Use a scope when it makes the change clearer, never forced.
- Lowercase type, scope and description; imperative wording (`add`, `fix`, `update`, `remove`); concise, preferably under 72 characters; never vague (`update`, `changes`, `fixed stuff`, `misc`).
- Inspect the actual changes first and choose the type from them. Mark breaking changes with `!`, e.g. `refactor(core)!: replace api client`.
- More examples: `perf(feed): build list items lazily`, `build(deps): upgrade go_router to 14.x`, `build(android): raise minsdk to 23`, `test(auth): add login form widget tests`.
- Follow the branch rules below when committing.

## Never commit or push without the user's command

Applies to every commit and every push (the user's rule, 2026-12-13).
- Never commit or push automatically, at the end of a task, or because the task seems to need it. Finish the work, run the checks, report, and then wait for the user's command.
- Commit only when the user's message explicitly says to commit. Push only when it explicitly says to push. A command to commit is not a command to push.
- A command covers only the work it names, at the time it is given. It does not carry over to later work: ask again next time.
- If the user says to wait, stop, or not commit or push, stop before the next git step, even in the middle of a commit or push sequence.

## Checks before ending a task and before every commit

Never end a task, and never commit, until every check below passes. If one fails, fix it and run all of them again.

1. `dart format --set-exit-if-changed .`: the code is formatted.
2. `flutter analyze`: no errors, warnings or infos.
3. `flutter test`: every test passes.
4. `flutter run` on a device or emulator: the app starts, the changed screens and flows work as intended, and the run log shows no exceptions, overflow errors or failed assertions.

Report the result of each check. If a check couldn't run, say which one and why. Never present unverified work as done, and never commit it.

## What goes into a commit

- When a dependency changes, commit `pubspec.yaml` and `pubspec.lock` together in one `build(deps)` commit. This is an app, so `pubspec.lock` is always committed.
- Never commit build output or local tool state: `build/`, `.dart_tool/`, `.flutter-plugins-dependencies`, IDE folders. `.gitignore` already covers these; don't force-add them.
- Never commit signing or secret files: `android/key.properties`, keystores (`*.jks`, `*.keystore`), iOS certificates and provisioning profiles, `.env` files, API keys. Warn the user if one is staged.
- Generated code (`*.g.dart`, `*.freezed.dart`): follow the project's choice once one is made, and keep it consistent.

## Branch names and branch workflow

Applies to every branch, push and pull request.

- Name branches `<type>/<short-description>`, or `<type>/<issue-number>-<short-description>` when the work tracks a GitHub issue: lowercase, words separated by hyphens, concise and specific (`feature/42-athlete-profile`), no spaces, vague names or unnecessary dates.
- Types: `feature/`, `fix/`, `hotfix/` (urgent production fixes), `refactor/`, `docs/`, `test/`, `chore/` (maintenance, dependencies, tooling), `style/`, `perf/`. `main` is stable, production-ready code; `develop` exists only if the project uses that workflow. Branch and commit prefixes differ: branch `feature/athlete-profile`, commit `feat(profile): add athlete profile screen`.
- **Never commit to or push to `main`** (the user's rule, 2026-12-13). Every push goes to a sub-branch off `main`, and work reaches `main` only through a pull request. This holds even for small changes.
- **Multiple commits, each easy to identify:** split the work on the branch into several commits, one per distinct piece of work (rules, CI, a feature, a fix, dependency updates…), each with its own Conventional Commit message. Never squash unrelated work into one commit.
- Before creating a branch, inspect the current branch, the working tree and the repository's instructions, and follow the documented branching strategy; never add `develop` or another permanent branch unnecessarily.
- One sub-branch per push: put all the work in hand on a single sub-branch off `main` (never on `main` itself), with one commit per piece of work (a fix, a feature, dependency updates, CI…), and push that sub-branch. Never split the work across several branches, even when the pieces are independent (the user's rule, 2026-11-24).
- Never switch branches when that could overwrite, discard or interfere with uncommitted user changes; never discard user changes or run destructive Git operations without explicit authorization; never create, rename, delete or switch branches without considering the user's workflow. Do not rename or delete existing branches just to enforce these names.
- See *PROGRESS.md* below: it is updated right before every push.
- Cleanup, without asking: when creating a new sub-branch, check `git branch --merged main` and delete the merged branches except the single most recently merged one, kept as a rollback point. Never delete a branch not merged into `main`, or the one checked out.

## PROGRESS.md

`PROGRESS.md` at the project root is a local progress log. It is gitignored, so it is never committed (the user's rule, 2026-12-13).
- Update it **only** when about to push: after the user has given the push command and before running `git push`. Never update it at any other time, not while working, not on commit, and not at the end of a task.
- When about to push, update `PROGRESS.md` and nothing else as part of the push.
- What to write:
  - add a dated entry at the top of its *Log* (newest first): the branch, each commit's short hash and what it built, and the user's request in their words;
  - bring its *Last updated* line up to date;
  - bring its *At a glance* row up to date: branch, number of commits, pushed, pull request or not yet.
- Never stage or commit `PROGRESS.md`, and never remove it from `.gitignore`.

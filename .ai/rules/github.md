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

### Every commit has a detailed body

Applies to every commit (the user's rule, 2026-12-13). The subject line above is the summary. The body, after one blank line, gives the details.
- Write the body from the actual staged changes: read `git diff --staged` first, and describe only what that commit contains.
- Say **what** changed, file by file or area by area, as a short bullet list: the files, screens, widgets, classes, packages or settings added, changed or removed.
- Say **why**, when the reason isn't obvious from the change: the bug it fixes, the requirement it meets, the decision behind it.
- Mention anything a reviewer must know: breaking changes (also as a `BREAKING CHANGE: <what breaks>` line), new dependencies and their versions, migrations or manual steps, and what was tested (the checks run, the device used).
- Wrap body lines at about 72 characters. Lowercase is not required in the body, and plain sentences are fine.
- Never leave the body empty, and never pad it with generic text ("various changes", "updated files"). A short commit still gets at least one specific line.
- Keep the trailer lines (such as `Co-Authored-By`) last, after the body.
- CI enforces the subject format and a non-empty body on every commit in a pull request (see *Rules and CI stay connected*).

Example:

```
feat(auth): add google sign-in

- add google_sign_in 6.2.1 with `flutter pub add google_sign_in`
- add GoogleAuthRepository in lib/features/auth/data/ to wrap the
  sign-in flow and map errors to AuthFailure
- add a "continue with google" button to LoginScreen, with loading
  and error states
- add unit tests for GoogleAuthRepository and widget tests for the
  new button states

Needed so users can sign in without creating a password.
Tested: dart format, flutter analyze, flutter test, flutter run on
Chrome.
```

## Never commit or push without the user's command

Applies to every commit and every push (the user's rule, 2026-12-13).
- Never commit or push automatically, at the end of a task, or because the task seems to need it. Finish the work, run the checks it needs, report, and then wait for the user's command.
- Commit only when the user's message explicitly says to commit. Push only when it explicitly says to push. A command to commit is not a command to push.
- A command covers only the work it names, at the time it is given. It does not carry over to later work: ask again next time.
- If the user says to wait, stop, or not commit or push, stop before the next git step, even in the middle of a commit or push sequence.

## Never push sensitive data

Applies to every commit and every push (the user's rule, 2026-12-19). The repository is public: whatever is pushed can be read and copied by anyone, and deleting it later doesn't take it back.
- Never commit passwords, secret keys, tokens, signing files, `.env` files, the local planning files or `docs/API.md`, nor anyone's personal details (email addresses, phone numbers, private addresses). The only keys allowed are Firebase's public app config, in the files FlutterFire generates.
- Commits use the GitHub private address (`...@users.noreply.github.com`) as author and committer, never a personal email.
- `.github/scripts/check-secrets.sh` enforces this in three places: before every commit and every push, through the git hooks in `.githooks/`, and in CI on every pull request. It checks each commit, so a secret removed by a later commit is still caught.
- The hooks must be on in every clone: `git config core.hooksPath .githooks`. Check it with `git config core.hooksPath` before the first commit of a session.
- Never bypass the check (`--no-verify`), and never loosen it to let something through. When it stops a commit, remove the data. If it is a false alarm, tell the user and fix the pattern.
- The script only knows common patterns. Still read `git diff --staged` for private data before every commit.
- If sensitive data was pushed, tell the user at once. Revoke it and make a new one first; cleaning the history comes second.

## Checks for Flutter code changes

Run these checks only when the work changes Flutter code, and run only the ones that change needs (the user's rule, 2026-12-13). Never run them for a task that doesn't touch Flutter code.

**Flutter code** is: `lib/`, `test/`, `integration_test/`, `pubspec.yaml` and `pubspec.lock`, `analysis_options.yaml`, `build.yaml` (code generation settings), the agencies' folders and the tool that applies them (`agencies/`, `tool/agency.dart`, `tool/agency/`), the 3D models (`assets/`), translations, and the platform folders `android/`, `ios/` and `web/`. The Flutter checks script and workflow (`.github/scripts/flutter-checks.sh`, `.github/workflows/flutter-ci.yml`) count too, since a change to them must be shown to work.

**Not Flutter code**: documentation and rule files (`*.md`, `.ai/`, `CLAUDE.md`), `.gitignore`, `.gitattributes`, `.claude/`, `.githooks/`, and the conventions CI (`check-conventions.sh`, `check-secrets.sh`, `conventions.yml`). For these, run none of the Flutter checks. Verify the change in the way that fits it instead, e.g. run `check-conventions.sh` after editing it.

The checks, and when each one is needed:

0. Generated code is current: `dart run tool/agency.dart check` finds the project as the agency's folder says (`agencies/README.md`), `flutter gen-l10n` changes no localization file in `lib/l10n/` (`app_localizations*.dart`), and `dart run build_runner build --delete-conflicting-outputs` changes no `*.g.dart` or `*.freezed.dart` file. Needed when an `.arb` file, `l10n.yaml`, a file with generated parts, a generator package or its settings, or something in `agencies/` or `tool/agency*` changed. `flutter-checks.sh` checks it by regenerating and comparing.
1. `dart format --set-exit-if-changed .`: the code is formatted. Needed when a Dart file changed.
2. `flutter analyze --fatal-infos --fatal-warnings`: no errors, warnings or infos. Needed whenever Flutter code changed.
3. Tests: run only the tests the change needs.
   - By default, run the test files that cover the changed code, e.g. `flutter test test/features/auth/` for a change in `lib/features/auth/`, plus any test that was added or changed.
   - Run the full suite (`flutter test`) only when the change can reach many features: shared code (`lib/app/`, `lib/core/`, `lib/shared/`, `lib/main.dart`), dependencies, `analysis_options.yaml`, or the Flutter checks script or workflow.
4. `flutter run` on a device or emulator: the app starts, the changed screens and flows work as intended, and the run log shows no exceptions, overflow errors or failed assertions. Needed only when the change alters what the app shows or does at runtime: screens, widgets, flows, startup, assets, platform configuration or a runtime dependency. Not needed for test-only or analysis-only changes.

`bash .github/scripts/flutter-checks.sh` runs checks 0–3 with the full suite, as CI does. Use it when the full suite is needed.

Never end a task, and never commit, until every needed check passes. If one fails, fix it and run the needed checks again.

Report the result of each check that ran. Say which checks were not needed and why (e.g. "no Flutter code changed"). If a needed check couldn't run, say which one and why. Never present unverified work as done, and never commit it.

## What goes into a commit

- When a dependency changes, commit `pubspec.yaml` and `pubspec.lock` together in one `build(deps)` commit. This is an app, so `pubspec.lock` is always committed.
- Never commit build output or local tool state: `build/`, `.dart_tool/`, `.flutter-plugins-dependencies`, IDE folders. `.gitignore` already covers these; don't force-add them.
- Never commit the local planning files `PLAN.md`, `TODO.md` and `PROGRESS.md`. They are gitignored; never force-add them or remove them from `.gitignore`.
- The files `tool/agency.dart` makes from an agency's folder are committed too, in the same commit as the folder's change, and never edited by hand. The project is always committed with the first agency (`dumaguete`) in use.
- Never commit signing or secret files: `android/key.properties` and `android/key-<agency>.properties`, keystores (`*.jks`, `*.keystore`), iOS certificates and provisioning profiles, `.env` files, API keys. Warn the user if one is staged.
- Generated code (`*.g.dart`, `*.freezed.dart`, and the localizations `lib/l10n/app_localizations*.dart`) is committed (`docs/adr/0001-riverpod-dio-freezed-committed-codegen.md`). Regenerate it with `dart run build_runner build --delete-conflicting-outputs` and `flutter gen-l10n`, and commit it in the same commit as the source it comes from (the `.arb` files for localizations). It must match the generators' output exactly: never edit it by hand. CI checks this (check 0 in *Checks for Flutter code changes*).

## Pull request titles

Applies to every pull request (the user's rule, 2026-12-13).
- Same format as a commit message: `<type>(<scope>): <short description>`, with the same types and scopes, e.g. `chore: add ai rules and ci`, `feat(auth): add google sign-in`.
- **No capital letters anywhere in the title**, not in the type, scope or description, and not at the start.
- Don't keep the title GitHub fills in from the branch name (e.g. `Chore/ai rules and ci`): replace it with a title in this format.
- Mark breaking changes with `!`, as in commits. Keep it concise, preferably under 72 characters.
- CI enforces this on every pull request (see *Rules and CI stay connected*). A pull request whose title fails it is not ready to merge.
- A title that breaks these rules must never stay on a pull request (the user's rule, 2026-12-13). Two safeguards:
  - **CI renames it.** When a pull request is opened, edited, reopened or updated with a title that breaks these rules, the *PR title* job renames it, then checks the new title. The new title is the only commit's subject when the pull request has one commit, otherwise one made from the branch name: `chore/ignore-planning-files` becomes `chore: ignore planning files` (`feature/` → `feat`, `hotfix/` → `fix`, other branch types keep their word, an issue number is dropped). The job still fails when it can't rename: a fork without write access, or a branch name that doesn't start with a known type.
  - **Links open with the title filled in.** When giving the user a link to open a pull request, never give the `pull/new/<branch>` link that `git push` prints, since GitHub fills in the branch name as the title. Give the compare link with the title set, after checking the title with `check-conventions.sh title`: `https://github.com/<owner>/<repo>/compare/main...<branch>?quick_pull=1&title=<url-encoded title>`.

## Rules and CI stay connected

The CI enforces this file, and runs the same scripts used locally, so a mistake is caught before the push instead of in CI (the user's rule, 2026-12-13).

| Rule in this file | Script | CI workflow |
|---|---|---|
| *Checks for Flutter code changes*, checks 0–3 | `.github/scripts/flutter-checks.sh` | `flutter-ci.yml` (job *Format, analyze and test*) |
| *Commit messages follow Conventional Commits* and *Every commit has a detailed body* | `.github/scripts/check-conventions.sh commits <base> <head>` | `conventions.yml` (job *Commit messages*) |
| *Pull request titles* | `.github/scripts/check-conventions.sh title "<title>"`, and `suggest-title <branch> [<base> <head>]` to rename a broken title | `conventions.yml` (job *PR title*: renames a broken title, then checks it) |
| *Never push sensitive data* | `.github/scripts/check-secrets.sh commits <base> <head>`; the hooks in `.githooks/` run it with `staged` and `pre-push` | `conventions.yml` (job *Sensitive data*) |

- Run the scripts locally before CI would:
  - the checks a Flutter code change needs, before committing it (see *Checks for Flutter code changes*); `bash .github/scripts/flutter-checks.sh` when the full suite is needed;
  - `bash .github/scripts/check-conventions.sh commits origin/main HEAD` before every push;
  - `bash .github/scripts/check-conventions.sh title "<title>"` before creating or renaming a pull request.
- `flutter-ci.yml` runs only on pushes and pull requests that touch Flutter code, through its `paths` list. Keep that list the same as the *Flutter code* list in *Checks for Flutter code changes*.
- `check-conventions.sh` reads the allowed commit types from the *Types* list in this file. Keep that list in its current form (`` - `type`: description ``), one type per line, and the types change in CI at the same time.
- When a rule that CI enforces changes, update its script or workflow in the same branch, and the other way round. Never let the rules and CI disagree.
- Never weaken, skip or bypass a CI check to make it pass. Fix the commit, the title or the code instead.

## Branch names and branch workflow

Applies to every branch, push and pull request.

- Name branches `<type>/<short-description>`, or `<type>/<issue-number>-<short-description>` when the work tracks a GitHub issue: lowercase, words separated by hyphens, concise and specific (`feature/42-athlete-profile`), no spaces, vague names or unnecessary dates. CI makes a pull request title from the branch name when one is needed (see *Pull request titles*), so keep the type and description accurate.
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

## TODO.md and PLAN.md

`PLAN.md` (the plan) and `TODO.md` (the list of open work, built from the plan) at the project root are local files. They are gitignored, so they are never committed (the user's rule, 2026-12-13).
- **Both hold open work only.** When a task or item is done, remove it from both files at once. Never leave it ticked (`- [x]`) or keep a "done" section.
- When the last task of a phase or the last item under a heading is done, remove that phase or heading too.
- `PLAN.md` keeps what still guides open work: its goal, the decisions table, the constraints, the review focus and the remaining tasks. Remove anything that only described finished work.
- Nothing is lost by removing items: `PROGRESS.md` records the work, commit by commit, when it is pushed, and the code, tests, glossary and ADRs hold what was built.
- Add new open work as it comes up, to `PLAN.md` under the phase it belongs to and as an item in `TODO.md`.
- Never stage or commit either file, and never remove them from `.gitignore`.

# The API contract is kept local, not committed

`docs/API.md`, the contract between this app and the backend, is a copy of `API.md` from the tenant-platform repository. It is gitignored and never committed here, by the project owner's choice (2026-12-13): the backend repository stays its only versioned home.

Everything in the app is still built from it field by field. `tool/check_api_contract.sh` compares the local copy with the backend's before work on an endpoint begins, and fails with a diff when they differ.

## Consequences

- CI and reviewers can't see the contract. The models, the test fixtures (copied from its examples) and the error mapping carry its rules into the repository instead.
- A fresh clone needs `API.md` copied from tenant-platform into `docs/` before work on an endpoint.

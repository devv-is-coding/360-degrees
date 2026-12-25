# Develop against the local Docker backend first

The app is built and tested against the tenant-platform repository's local Docker stack (`http://dumaguete.localhost:8000/api/v1/`) first, and pointed at the live domain (`https://tenant-360degrees.devv-travels.world`) only at release hardening. When this was decided (2026-12-13), every live agency API answered `500 Server Error` while the local stack answered correctly (live answers since 2026-12-19), and the local stack can be reset and seeded at will.

A phone or emulator cannot resolve `*.localhost` on the development PC. In debug and profile builds (never release), the app's HTTP connection can therefore be pointed at another host (`DEV_CONNECT_HOST=127.0.0.1`, with `adb reverse tcp:8000 tcp:8000`) while the URL, and so the `Host` header, keeps the agency's domain, which the local proxy routes by. Release builds refuse plain HTTP and this override.

## Consequences

- Plain HTTP to the local stack is allowed in debug and profile builds only, so performance can be measured against it (profile mode); release builds refuse it.
- Every flow is checked again on live before release; anything the live API answers differently is fixed in the backend, never worked around in the app.

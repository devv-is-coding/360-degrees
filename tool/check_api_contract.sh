#!/usr/bin/env bash
# Checks that this app's copy of the API contract (docs/API.md, kept local and gitignored,
# see docs/adr/0005-api-contract-kept-local.md) still matches the backend's API.md in the
# tenant-platform repository. Run it before building against an endpoint.
#
# Usage:
#   bash tool/check_api_contract.sh [<path to tenant-platform>]
#
# The backend path defaults to ../tenant-platform (next to this repository) and can also be
# set with TENANT_PLATFORM_DIR. Exits 0 when the two match, 1 with a diff when they differ,
# 2 when either file is missing.
set -euo pipefail

root=$(git rev-parse --show-toplevel 2>/dev/null) || {
  echo "run this inside the dgte_degrees repository" >&2
  exit 2
}
backend=${1:-${TENANT_PLATFORM_DIR:-"$root/../tenant-platform"}}
ours="$root/docs/API.md"
theirs="$backend/API.md"

if [ ! -f "$ours" ]; then
  echo "missing: $ours. Copy API.md from the tenant-platform repository into docs/." >&2
  exit 2
fi
if [ ! -f "$theirs" ]; then
  echo "missing: $theirs. Pass the tenant-platform path, or set TENANT_PLATFORM_DIR." >&2
  exit 2
fi

status=0
diff -u --strip-trailing-cr "$ours" "$theirs" || status=$?
case $status in
  0) echo "API contract in sync" ;;
  1)
    echo "API contract out of sync: docs/API.md differs from $theirs (diff above)." >&2
    echo "Copy the backend's API.md into docs/, then update the app where the contract changed." >&2
    exit 1
    ;;
  *)
    echo "couldn't compare the two files (diff exited $status)" >&2
    exit 2
    ;;
esac

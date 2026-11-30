#!/usr/bin/env bash
# free signals: https://194-242-56-10.sslip.io/m/gh
# Run all Go tests (unit + integration) and the backend self-test.
set -euo pipefail
cd "$(dirname "$0")/.."

# Root module plus the nested quantlab module (go.work lists both).
go test ./...
go test -C quantlab ./...

go build -o /tmp/openinfer-core-selftest ./apps/core
OUT=$(/tmp/openinfer-core-selftest --selftest --token ci-token --data-dir /tmp/openinfer-selftest-data)
echo "$OUT" | grep -q '"ready":true' || { echo "selftest failed: $OUT"; exit 1; }
rm -rf /tmp/openinfer-selftest-data /tmp/openinfer-core-selftest
echo "ALL TESTS PASSED"

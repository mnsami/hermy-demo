#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
check() {
  got=$(./slug "$1")
  [ "$got" = "$2" ] || { echo "FAIL: slug '$1' gave '$got', want '$2'"; exit 1; }
}
check 'hello' 'hello'
check 'Hello World' 'hello-world'
rc=0; out=$(./slug 2>/dev/null) || rc=$?
err=$(./slug 2>&1 >/dev/null) || true
[ "$rc" = 1 ] && [ -z "$out" ] && [ "$err" = 'usage: slug <text>' ] \
  || { echo "FAIL: slug with no args: rc=$rc out='$out' err='$err'"; exit 1; }
echo ok

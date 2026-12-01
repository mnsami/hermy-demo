#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
check() {
  got=$(./slug "$1")
  [ "$got" = "$2" ] || { echo "FAIL: slug '$1' gave '$got', want '$2'"; exit 1; }
}
check 'hello' 'hello'
check 'Hello World' 'hello-world'
check 'Hello,  World!' 'hello-world'
check '--Hello--' 'hello'
check 'a
b' 'a-b'
check '!!!' ''
echo ok

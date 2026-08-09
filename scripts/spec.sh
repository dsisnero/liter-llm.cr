#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
[ -d .lib ] || ./scripts/download_ffi.sh
crystal spec --no-debug --link-flags="-L$(pwd)/.lib -Wl,-rpath,$(pwd)/.lib"

#!/usr/bin/env bash
# Fetch the prebuilt liter-llm-ffi shared library from the upstream GitHub
# release and stage it into .lib/ for crystal linking.
set -euo pipefail

VERSION="${LITER_LLM_FFI_VERSION:-1.16.0}"
REPO="${LITER_LLM_FFI_REPO:-xberg-io/liter-llm}"
LIB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/.lib"
mkdir -p "$LIB_DIR"

detect_target() {
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64)  echo "x86_64-unknown-linux-gnu" ;;
    Linux-aarch64) echo "aarch64-unknown-linux-gnu" ;;
    Darwin-arm64)  echo "aarch64-apple-darwin" ;;
    Darwin-x86_64) echo "x86_64-apple-darwin" ;;
    MINGW*|MSYS*|CYGWIN*) echo "x86_64-pc-windows-msvc" ;;
    *) echo "unsupported platform: $(uname -s)-$(uname -m)" >&2; exit 1 ;;
  esac
}

TARGET="$(detect_target)"
ASSET="liter_llm_ffi-v${VERSION}-${TARGET}.tar.gz"
URL="https://github.com/${REPO}/releases/download/v${VERSION}/${ASSET}"
echo "Downloading ${ASSET} from ${REPO}..."
curl -fL --retry 3 -o "${LIB_DIR}/${ASSET}" "$URL"
tar -xzf "${LIB_DIR}/${ASSET}" -C "${LIB_DIR}"
rm -f "${LIB_DIR}/${ASSET}"
find "${LIB_DIR}" -type f \( -name "libliter_llm_ffi.so" -o -name "libliter_llm_ffi.dylib" -o -name "liter_llm_ffi.dll" \) -exec cp {} "${LIB_DIR}/" \;
echo "liter-llm-ffi staged at ${LIB_DIR}"

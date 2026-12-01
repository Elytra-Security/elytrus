#!/bin/sh
# Elytrus public binary installer for Linux and macOS.
# Installs only a checksum-verified 2026.02 release archive.
set -eu

REPO='Elytra-Security/elytrus'
VERSION=${ELYTRUS_VERSION:-2026.02}
DEST=${ELYTRUS_INSTALL_DIR:-"$HOME/.local/bin"}

case "$VERSION" in
  *[!0-9.]*|'') echo 'Invalid ELYTRUS_VERSION' >&2; exit 1 ;;
esac
case "$VERSION" in
  *.*) : ;;
  *) echo 'Expected a dotted version such as 2026.02' >&2; exit 1 ;;
esac

OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)
case "$OS" in
  linux|darwin) : ;;
  *) echo "Unsupported OS: $OS. Download the Windows ZIP from the Releases page." >&2; exit 1 ;;
esac
case "$ARCH" in
  x86_64|amd64) ARCH=amd64 ;;
  aarch64|arm64) ARCH=arm64 ;;
  *) echo "Unsupported architecture: $ARCH" >&2; exit 1 ;;
esac

if ! command -v curl >/dev/null 2>&1; then
  echo 'curl is required to download the official release.' >&2
  exit 1
fi

ASSET="elytrus-${VERSION}-${OS}-${ARCH}.tar.gz"
URL="https://github.com/${REPO}/releases/download/v${VERSION}"
WORK=$(mktemp -d "${TMPDIR:-/tmp}/elytrus-install.XXXXXXXX") || exit 1
trap 'rm -rf "$WORK"' 0
trap 'exit 1' 1 2 3 15

printf 'Downloading Elytrus %s for %s/%s...\n' "$VERSION" "$OS" "$ARCH"
curl -fsSL --retry 2 -o "$WORK/$ASSET" "$URL/$ASSET"
curl -fsSL --retry 2 -o "$WORK/checksums.txt" "$URL/checksums.txt"

COUNT=$(awk -v a="$ASSET" '$2==a || $2==("*"a) {n++} END {print n+0}' "$WORK/checksums.txt")
if [ "$COUNT" -ne 1 ]; then
  echo "Expected exactly one SHA-256 manifest entry for $ASSET; found $COUNT. Refusing install." >&2
  exit 1
fi
EXPECTED=$(awk -v a="$ASSET" '$2==a || $2==("*"a) {print $1}' "$WORK/checksums.txt")
if ! printf '%s\n' "$EXPECTED" | grep -Eq '^[a-fA-F0-9]{64}$'; then
  echo 'Invalid checksum manifest entry. Refusing install.' >&2
  exit 1
fi
if command -v sha256sum >/dev/null 2>&1; then
  ACTUAL=$(sha256sum "$WORK/$ASSET" | awk '{print $1}')
elif command -v shasum >/dev/null 2>&1; then
  ACTUAL=$(shasum -a 256 "$WORK/$ASSET" | awk '{print $1}')
else
  echo 'Neither sha256sum nor shasum is available. Cannot verify archive.' >&2
  exit 1
fi
if [ "$ACTUAL" != "$EXPECTED" ]; then
  echo "SHA-256 verification failed for $ASSET. Refusing install." >&2
  exit 1
fi
printf 'SHA-256 verified: %s\n' "$ASSET"

mkdir -p "$WORK/extracted"
tar -xzf "$WORK/$ASSET" -C "$WORK/extracted"
MATCHES=$(find "$WORK/extracted" -type f -name elytrus | wc -l | tr -d ' ')
if [ "$MATCHES" -ne 1 ]; then
  echo "Expected one elytrus executable in the archive; found $MATCHES. Refusing install." >&2
  exit 1
fi
BINARY=$(find "$WORK/extracted" -type f -name elytrus -print | head -n 1)
mkdir -p "$DEST"
install -m 0755 "$BINARY" "$DEST/elytrus"
printf 'Installed %s\n' "$DEST/elytrus"
"$DEST/elytrus" version
printf '\nRun: elytrus doctor; then cd to your project and run elytrus init.\n'
printf 'If elytrus is not found, add %s to PATH.\n' "$DEST"

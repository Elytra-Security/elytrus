# Installing Elytrus 2026.02

**Official download location:** https://github.com/Elytra-Security/elytrus/releases/tag/v2026.02

Elytrus 2026.02 is distributed as binary archives. Source code is not included. The engine uses the signed production rules pack version 2026.01.

## Release assets

| Operating system | CPU | Filename |
| --- | --- | --- |
| Linux | x86-64 | `elytrus-2026.02-linux-amd64.tar.gz` |
| Linux | arm64 | `elytrus-2026.02-linux-arm64.tar.gz` |
| macOS | Intel | `elytrus-2026.02-darwin-amd64.tar.gz` |
| macOS | Apple Silicon | `elytrus-2026.02-darwin-arm64.tar.gz` |
| Windows | x86-64 | `elytrus-2026.02-windows-amd64.zip` |

The release also includes `checksums.txt`, `checksums.txt.asc`, `elytrus-release-signing-public-key.asc` and `elytrus-2026.02-sbom-cyclonedx.json`. These assets are expected for the 2026.02 release; verify they are present before relying on the instructions. The build matrix is cross-compiled; test the binaries in your target environment before production automation.

## Linux: example for x86-64

```sh
BASE=https://github.com/Elytra-Security/elytrus/releases/download/v2026.02
curl -fLO "$BASE/elytrus-2026.02-linux-amd64.tar.gz"
curl -fLO "$BASE/checksums.txt"
sha256sum -c checksums.txt --ignore-missing
mkdir -p "$HOME/.local/bin"
tar -xzf elytrus-2026.02-linux-amd64.tar.gz
# The executable is named elytrus. Locate it in the extracted archive
# and install it into $HOME/.local/bin, then add that directory to PATH.
```

**Do not install** if checksum verification fails or the expected archive is missing from the checksum manifest. The public `install.sh` automates verification and executable placement for Linux and macOS.

## macOS

Download the correct `darwin` archive and `checksums.txt` from the same release. macOS provides `shasum -a 256`, whereas Linux typically provides `sha256sum`:

```sh
# Example for Apple Silicon, after downloading both files
awk '$2 == "elytrus-2026.02-darwin-arm64.tar.gz" { print }' checksums.txt | shasum -a 256 -c -
```

Confirm the manifest contains **exactly one** matching entry before trusting its output. Extract the archive and install the `elytrus` executable in a directory on `PATH`. macOS may present additional operating-system security checks for unsigned/not-notarized binaries; follow your organization's policy rather than bypassing it automatically.

## Windows x86-64

Download `elytrus-2026.02-windows-amd64.zip` and `checksums.txt` from the same release. Verify in PowerShell:

```powershell
Get-FileHash .\elytrus-2026.02-windows-amd64.zip -Algorithm SHA256
```

Compare the hash with the exact filename entry in `checksums.txt`. Extract the archive, locate `elytrus.exe`, and add its directory to `PATH` as appropriate. No Windows installation script is bundled.

## Verify the installed tool

```sh
elytrus version
elytrus rules verify
elytrus doctor
```

Expected release identity: **engine 2026.02**, **signed bundled rules pack 2026.01**.

In a project repository:

```sh
elytrus init
elytrus gate --strict
elytrus attest --verify
```

The final command verifies signed evidence only if the repository has an available signing key and the gate produced a signed bundle. Treat scanner-health gaps as limitations on the outcome.

## Offline and online behavior

`elytrus gate` runs in offline mode by default. `elytrus gate --online` enables public vulnerability-intelligence lookups and can disclose package names/versions to OSV and GitHub sources. Local external scanners may independently access the network. See [Privacy](../PRIVACY.md) and [Limitations](limitations.md).

## Integrity and signatures

`checksums.txt` binds each archive to its published digest. For 2026.02 the owner signs `checksums.txt` with an OpenPGP detached signature, separately from the signed Git commit and signed production rules pack.

Download `checksums.txt`, `checksums.txt.asc`, and `elytrus-release-signing-public-key.asc` from the **same official v2026.02 release**. The public key is also available in [the distribution repository](release-signing-public-key.asc) after publication.

Expected **release-archive signing key fingerprint** (owner GPG key):

`6724 BDD8 67B3 6731 EAC7 C465 A80B E4BE ABB5 5B62`

On a trusted machine with GnuPG:

```sh
gpg --show-keys --with-fingerprint elytrus-release-signing-public-key.asc
# Compare the full fingerprint with an independently trusted copy.
gpg --import elytrus-release-signing-public-key.asc
gpg --verify checksums.txt.asc checksums.txt
sha256sum -c checksums.txt --ignore-missing
```

A mathematically valid signature does not by itself prove that you have the correct public key: establish trust in the fingerprint through a trusted source. The release-signing key is **not** the product's embedded rules-pack key, and neither is a per-project evidence key.

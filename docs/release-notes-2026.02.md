# Elytrus 2026.02 Release Notes

**Distribution:** public binary release for Linux amd64/arm64, macOS amd64/arm64, and Windows amd64.

**Engine:** 2026.02  
**Bundled production rules pack:** signed 2026.01 (unchanged)  
**Final binary source commit:** `67ec446fe93bc14082a50bc54748a20f0976ccf8` (private, owner-signed). Source code is not published in this repository.

## Changes

- Optional `elytrus gate --online` vulnerability intelligence for exactly-versioned Go, Python and npm dependencies through OSV and supplementary GitHub Advisory lookups, with CISA KEV annotation. Offline operation remains the default.
- npm dependency discovery from `package-lock.json` v1/v2/v3 and `npm-shrinkwrap.json`, including nested dependencies, scoped packages and distinct installed versions.
- Improved govulncheck stream parsing and vulnerability identification; more precise handling of regex and SQL-shaped values that are not hardcoded credentials.
- Version-aware online enrichment rather than duplicate findings; conservative historical resolution handling when coverage is incomplete.
- Stable finding identity, clearer remediation information, exception governance and backward compatibility with 2026.01 project state.
- Updated `doctor`, `version`, release documentation, CLI tests and cross-platform binary packaging.

## Risk and enforcement semantics

Online-only advisory results are **warnings**, not gate blockers. They do not establish that an affected package is reachable. Existing analyzer findings retain their independent gate enforcement. The output explicitly discloses missing scanners, unavailable sources, API rate limits and missing exact-version dependency inventories.

## Distribution files

| Asset | Purpose |
| --- | --- |
| `elytrus-2026.02-linux-amd64.tar.gz` | Linux x86-64 binary archive |
| `elytrus-2026.02-linux-arm64.tar.gz` | Linux arm64 binary archive |
| `elytrus-2026.02-darwin-amd64.tar.gz` | macOS Intel binary archive |
| `elytrus-2026.02-darwin-arm64.tar.gz` | macOS Apple Silicon binary archive |
| `elytrus-2026.02-windows-amd64.zip` | Windows x86-64 binary archive |
| `checksums.txt` | SHA-256 digests for release archives |
| `checksums.txt.asc` | Owner GPG detached signature over the checksum manifest |
| `elytrus-release-signing-public-key.asc` | Public verification key (fingerprint `6724BDD867B36731EAC7C465A80BE4BEABB55B62`) |
| `elytrus-2026.02-sbom-cyclonedx.json` | CycloneDX binary SBOM |

Each archive contains the platform executable and public license, README, limitations and release-notes documents. The public installer is distributed in the repository separately from the archives.

## Build and validation

The release engineering report records Go 1.27.4 used to remove a known standard-library advisory, `golang.org/x/sys` v0.44.0, passing build/vet/full Go tests/race checks, and a successful local self-gate. The five targets were **cross-compiled**. Cross-compilation does not demonstrate successful runtime execution on macOS or Windows.

The self-gate acceptance recorded scanner-health gaps and unsigned self-gate evidence when no repository signing key was configured. These qualifications must not be omitted from any release assurance statement.

Verify download hashes against the manifest belonging to the same `v2026.02` release. The owner publishes a detached GPG signature over `checksums.txt` and the corresponding public verification key with this release. Verify both the full key fingerprint and the signature using the procedure in [Installation](installation.md). This is separate from the already signed production rules pack.

## Known limitations and upgrade

- Signed production rules pack remains version 2026.01; the separate 2026.02 rules-pack candidate is not promoted.
- Yarn and pnpm are not supported by online dependency inventory.
- GitHub API rate limiting may reduce advisory coverage.
- Mid-path recursive `**` excludes are not supported.
- External scanner installation and configuration affect evidence completeness.
- Repositories using 2026.01 can migrate automatically on first gate run; retain backups and review the resulting evidence.

Read [Known limitations](limitations.md), [Privacy](../PRIVACY.md), and [Installation](installation.md) before use.

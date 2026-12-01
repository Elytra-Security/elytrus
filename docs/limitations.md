# Elytrus 2026.02: Known Limitations

Engine version: **2026.02**. Bundled signed production rules pack: **2026.01**. These components are versioned independently.

## Offline and online behavior

- Optional online intelligence is disabled unless `gate --online` is selected. Independently installed analyzers may access their own vulnerability databases or external services even when Elytrus online intelligence is disabled.
- Online-only advisory matches are nonblocking, including under `--strict`. An existing analyzer finding keeps its original blocking severity even when enriched with public advisory data.
- A dependency advisory based on package name and version does not prove reachability. Only a source analyzer that actually established reachability may support that stronger statement.
- An unavailable, invalid, blocked or rate-limited external source produces an explicit coverage gap. No findings observed under incomplete coverage must not be reported as proof that the application is clean.
- GitHub Advisory requests can encounter unauthenticated rate limits. Once an identified rate limit occurs, Elytrus stops further GHSA requests in that scan and reports packages not queried. Results from other sources remain available.

## Dependency discovery

| Ecosystem | Version source | Limitations |
| --- | --- | --- |
| Go | Versioned `go.mod` require directives | Unversioned/local replacements cannot be matched to an upstream advisory version |
| Python | Exactly pinned `requirements*.txt` entries | Unpinned requirements and environment-only dependencies are not guessed |
| npm | Resolved `package-lock.json` v1/v2/v3 and `npm-shrinkwrap.json` entries | Unpublished git/file/link resolutions have no authoritative published version |

Yarn and pnpm lockfiles are recognized as **unsupported** for online dependency inventory. Other ecosystems such as Rust, Java and C/C++ do not have equivalent direct online inventory lookup in this release.

## Exclusion patterns

Supported patterns include exact repository-relative paths, `*` and `?` within a single path segment, and trailing `/**` for a directory and its descendants. Recursive `**` in the **middle** of a path is not supported. Enumerate explicit depths instead; do not rely on a nonmatching exclusion for security-sensitive paths.

Lockfile discovery follows the stack detector's built-in skip rules; a general exclude path is not a guarantee that an input lockfile is excluded from inventory.

## Tooling and gate health

Elytrus uses external analyzers where available. `elytrus doctor` reports local availability. Some missing scanners may make a strict/release gate incomplete or cause an error according to configured policy; others are reported as degraded or unavailable coverage. Read scanner health alongside the gate result. Absence of a scanner result is not a positive security assessment.

## Evidence signing

Evidence is signed only when the repository's evidence-signing key is available. If the key is missing, Elytrus warns that the bundle is unsigned. `elytrus attest --verify` must not be interpreted as successful verification of an unsigned or tampered bundle. The production rules-pack signature is separate from repository evidence signing.

## Compatibility

2026.01 state is migrated forward by the 2026.02 engine using an idempotent, journaled process. Historical evidence and accepted-risk decisions are not rewritten for the new release.

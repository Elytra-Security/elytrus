<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/elytrus-horizontal-mono-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/elytrus-horizontal-mono-light.svg">
  <img alt="Elytrus" src="assets/elytrus-horizontal-mono-light.svg" width="320">
</picture>

**Assurance before software moves forward.**

[Binary license](LICENSE-BINARY.md) | [Releases](https://github.com/Elytra-Security/elytrus/releases) | [Security](SECURITY.md) | [Privacy](PRIVACY.md)

</div>

# Elytrus 2026.02

Elytrus is a free, local-first software assurance gate. It detects technology stacks, orchestrates security and quality checks, applies a signed rules pack, and produces findings and evidence for review. It does not contain an LLM or an agentic AI component.

**This is the public binary distribution repository, not the private engine source repository.** Public rules and documentation are available here. Source code is not distributed under the binary license.

| Component | Release version |
| --- | --- |
| Elytrus engine | **2026.02** |
| Bundled signed production rules pack | **2026.01** |
| Optional online vulnerability intelligence | Available with `gate --online`; off by default |

The engine and rules pack have separate version lifecycles. The unsigned 2026.02 rules-pack candidate is **not** the production pack in this release.

## Install

Download Elytrus 2026.02 from [the release page](https://github.com/Elytra-Security/elytrus/releases/tag/v2026.02). The release includes versioned archives, `checksums.txt`, a detached GPG signature and public verification key, and a CycloneDX binary SBOM.

On Linux or macOS, download the public installer script, inspect it, and run it:

```sh
curl -fL -o install.sh https://raw.githubusercontent.com/Elytra-Security/elytrus/main/install.sh
sh install.sh
```

The installer downloads the appropriate **2026.02 archive**, requires a matching SHA-256 checksum, extracts the executable and installs it in `${ELYTRUS_INSTALL_DIR:-$HOME/.local/bin}`. It refuses installation if verification fails. Ensure the install directory is on your `PATH`.

For Windows, or for manual installation on any platform, follow [Installation and verification](docs/installation.md).

| Platform | Release asset |
| --- | --- |
| Linux x86-64 | `elytrus-2026.02-linux-amd64.tar.gz` |
| Linux arm64 | `elytrus-2026.02-linux-arm64.tar.gz` |
| macOS Intel | `elytrus-2026.02-darwin-amd64.tar.gz` |
| macOS Apple Silicon | `elytrus-2026.02-darwin-arm64.tar.gz` |
| Windows x86-64 | `elytrus-2026.02-windows-amd64.zip` |

All five targets are cross-compiled. Cross-compilation does not establish runtime validation on every OS. Check the [release notes](docs/release-notes-2026.02.md) for the validation status.

## First run

From the root of the repository you want to assess:

```sh
elytrus version
elytrus doctor
elytrus init
elytrus gate --strict
elytrus attest --verify
```

`init` prepares local configuration and an evidence signing key. A gate executed without a configured signing key can still produce findings, but it warns that its evidence is unsigned; do not treat that evidence as a verified attestation.

Every gate run prints its run ID and an evidence directory under `.elytrus/runs/`. Depending on available analyzers, evidence can include JSON findings, Markdown and HTML reports, SARIF, raw scanner results, a software bill of materials, hashes and an attestation.

`doctor` reports tool availability. Missing external analyzers are reported as coverage gaps, not silently treated as successful scans. The policy and selected gate mode determine the exit status.

## Offline by default, online when requested

```sh
elytrus gate                  # offline by default
elytrus gate --strict         # enforce strict gate policy
elytrus gate --online         # add optional public vulnerability intelligence
elytrus gate --strict --online
```

With `--online`, Elytrus looks up **exactly versioned** dependencies against OSV and GitHub Advisory data and annotates matches with CISA Known Exploited Vulnerabilities (KEV) information where available. Supported inventory sources are versioned Go `go.mod` requirements, exactly pinned Python `requirements*.txt` entries, and npm `package-lock.json` v1/v2/v3 or `npm-shrinkwrap.json` entries.

Online-only advisories are **nonblocking warnings**, including in strict mode. If an existing scanner finding is enriched by online intelligence, it retains its original gate enforcement. A dependency advisory does not imply exploitability or code-path reachability.

Unpinned or unavailable dependencies, source failures and GitHub rate limiting are disclosed as coverage gaps. **No advisories found is not the same as complete vulnerability coverage.** Yarn and pnpm lockfile inventory is not supported in 2026.02.

The core Elytrus engine does not transmit your source code or evidence bundle. Explicit `--online` requests send package names and pinned versions to third-party vulnerability services. External analyzers may also perform their own network access independently of this switch. See [Privacy](PRIVACY.md).

## Findings, baselines and accepted risk

Elytrus provides stable finding identities across line movement, preserves historical 2026.01 evidence and supports an idempotent migration of older baseline state.

```sh
elytrus explain ETR-VULN-002
elytrus baseline create
elytrus gate --strict --new-only
elytrus baseline status
elytrus remediation
```

Review a finding before fixing it, excluding it or accepting its risk. Exceptions are time-bound governance records, not permanent vulnerability suppressions. See [Handling findings](docs/handling-findings.md) and [Configuration](docs/configuration.md).

Exclusion syntax supports exact paths, single-segment `*` and `?`, and trailing `/**`. Recursive `**` in the middle of a path is **not supported**; do not assume such a pattern excludes nested files.

## Useful commands

| Command | Purpose |
| --- | --- |
| `elytrus init` | Initialize configuration and local evidence signing |
| `elytrus doctor` | Show scanner availability and coverage readiness |
| `elytrus gate [--strict] [--online]` | Run the assurance gate, optionally using public advisory sources |
| `elytrus gate --new-only` | Apply the existing-finding baseline policy |
| `elytrus attest --verify` | Verify the latest run's attestation and evidence hashes |
| `elytrus rules verify` | Verify the signed bundled 2026.01 production pack |
| `elytrus rules list` | List effective rules |
| `elytrus explain <RULE-ID>` | Explain rule purpose, evidence and remediation |
| `elytrus audit` | Generate an audit report |
| `elytrus version` | Show engine, build and production pack identity |

Refer to `elytrus --help` for the full command set and the actual build's available flags.

## Evidence and CI

The rules pack has its own Elytra signature, separate from the per-repository evidence signing key generated during `init`. Verify it with `elytrus rules verify`. Use `elytrus attest --verify` for evidence from a properly initialized repository. Neither verification can be substituted by a checksum alone.

For CI, use the example in [docs/github-actions.yml](docs/github-actions.yml). It verifies the downloaded archive and **fails the job when the gate fails** while retaining SARIF where available. A gate's evidence completeness percentage and scanner-health record must be considered alongside its PASS/BLOCKED status.

Elytrus supports evidence relevant to secure development and ISO/IEC 27001:2022 Annex A controls; its output is **not a certification** or a guarantee of vulnerability-free software.

## Documentation

- [Installation and release integrity](docs/installation.md)
- [Release notes: 2026.02](docs/release-notes-2026.02.md)
- [Known limitations](docs/limitations.md)
- [Configuration](docs/configuration.md)
- [Handling findings](docs/handling-findings.md)
- [GitHub Actions example](docs/github-actions.yml)
- [Security reporting](SECURITY.md)
- [Privacy](PRIVACY.md)
- [Contributing public rules](CONTRIBUTING.md) and [rule authoring](rules/AUTHORING.md)

**Binary distribution:** [LICENSE-BINARY.md](LICENSE-BINARY.md). Public rule licensing is described in the license and rule directories. The engine's source remains private in this release.

Built by [Elytra Security](https://elytrasecurity.com) | info@elytrasecurity.com

---

## Supported stacks and checks

Elytrus detects supported technology stacks and selects applicable assurance checks. Coverage depends on the installed external analyzers, repository contents and selected gate policy.

| Stack or component | Assurance coverage |
| --- | --- |
| Go | Build and test checks, dependency integrity, static analysis, govulncheck, and secure-coding checks |
| Python | Source analysis, tests, linting, security analysis, and dependency auditing where the necessary tools and manifests are available |
| Node.js / npm | JavaScript and TypeScript project checks, npm dependency auditing, lockfile integrity, and exact-version vulnerability intelligence |
| React / browser-facing code | Applicable frontend security checks, including sensitive data and client-side security patterns |
| SQL and migrations | Applicable migration safety, configuration, governance, and repository integrity checks |
| Shell scripts and CI/CD | Applicable script, pipeline, secret, configuration, and release-readiness checks |
| Cross-stack | Secrets, dependency and supply-chain risk, SBOM, privacy, evidence, accepted risks, and policy enforcement |

### Vulnerability intelligence by ecosystem

The optional `elytrus gate --online` feature supports exact-version dependency lookups for:

- Go modules in `go.mod`
- Python packages pinned in `requirements*.txt`
- npm dependencies resolved in `package-lock.json` v1/v2/v3 or `npm-shrinkwrap.json`

It uses OSV and GitHub Advisory data, with CISA KEV enrichment where available.

**Important:** Detecting a technology stack does not mean every possible vulnerability class is covered. Java, Rust and C/C++ do not have equivalent first-class online dependency inventory support in 2026.02. Yarn and pnpm lockfiles are not supported by this feature.

Use `elytrus doctor` and review scanner-health records to establish which checks actually executed. A missing analyzer is a coverage gap, not evidence that the application is secure.

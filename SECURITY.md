# Security Policy

## Reporting a vulnerability

Please **do not** file public GitHub issues containing exploit details, credentials, private repository contents or unreleased security findings.

Email **info@elytrasecurity.com** with the affected Elytrus version, reproduction steps, impact, and relevant sanitized logs. Elytra Security follows a coordinated disclosure process.

Target response times (not guarantees): acknowledgement within two business days, initial assessment within five business days, and a remediation plan for critical issues within 30 days.

## Supported versions

**2026.02** is the current binary release once published. **2026.01** remains available in prior release history; users should upgrade to the latest published release for current fixes. Support for older versions is evaluated case by case. The production rules pack bundled into engine 2026.02 is independently versioned **2026.01**.

## Distribution integrity

Only download release files from [the official public releases](https://github.com/Elytra-Security/elytrus/releases). Verify archive SHA-256 values using the `checksums.txt` published with the **same release**. A matching checksum checks consistency with that manifest; it is not a substitute for an authenticated release signature. For v2026.02 the owner also publishes `checksums.txt.asc` and an OpenPGP public verification key. Verify the full key fingerprint (`6724BDD867B36731EAC7C465A80BE4BEABB55B62`) through a trusted channel, then verify the detached signature as described in [Installation](docs/installation.md).

After installation, run `elytrus version` and `elytrus rules verify`. In a repository initialized for signing, run `elytrus attest --verify` to check the latest evidence bundle.

A successful gate with unavailable scanners or incomplete external intelligence is **not** proof of complete security coverage.

## Release security

Elytrus is checked with its own assurance gate prior to release. The gate result, scanner-health gaps and evidence-signing status should be evaluated together. Source code is maintained separately from this public binary distribution repository.

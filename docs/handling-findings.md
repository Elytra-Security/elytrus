# Handling Findings in Elytrus 2026.02

Elytrus reports code and dependency findings together with scanner-health and external-intelligence coverage. Always read **both** the findings and the coverage information before deciding that a repository is safe to release.

## Classify the evidence

| Situation | Appropriate response |
| --- | --- |
| A real defect with a practical fix | Correct the code, dependency or configuration; rerun the gate |
| A demonstrated false positive | Record why it is false, improve the detector or use a narrowly justified exclusion |
| A genuine risk being temporarily accepted | Use the documented accepted-risk governance process, including owner, approval and expiry |
| Existing technical debt to manage | Establish a baseline and use new-only enforcement with a remediation backlog |
| An unavailable or rate-limited scanner | Restore the scanner or state incomplete coverage; do **not** record a negative finding |

Example:

```sh
elytrus gate --strict
elytrus explain ETR-VULN-002
elytrus baseline create
elytrus gate --strict --new-only
elytrus baseline status
elytrus remediation
```

## Dependency advisories and reachability

With `--online`, a match between a versioned package and a public advisory is a **dependency advisory**. It is not proof that application code reaches the vulnerable function. Online-only advisory warnings do not block the gate. If an existing analyzer finding is enriched with CVE, GHSA or KEV information, the original analyzer's blocking policy remains in force.

A lookup failure, unsupported lockfile, unpinned dependency or GitHub rate-limit response is not a finding of absence. The associated ecosystem or data source has incomplete coverage. Do not close a historical vulnerability on the strength of that gap.

## Accepted risks and expiry

An accepted risk is a documented exception to an identified finding, not a generic declaration that the repository is secure. Document the affected rule/finding, compensating controls, accountable owner, approver, review date and expiry. The 2026.02 engine enforces the maximum exception period and reports expired records rather than treating them as valid suppressions.

Do not copy historical example exception JSON from an older release without checking the current schema. Initialize or migrate with the current binary and retain your existing project history and governance records. Do not edit or rebaseline solely to make the gate pass.

## Stable finding identities and migration

2026.02 uses stable finding identities to reduce false changes caused by line movement. The 2026.01 baseline/state migration is designed to be journaled, idempotent and fail-safe. Review migration output and maintain backups before first use in a business-critical repository. Existing historical evidence is not rewritten.

## Exclusions

Use a narrowly scoped exclusion only after validating that the content is irrelevant to the rule. Supported patterns include exact paths, single-segment `*` and `?`, and trailing `/**`. **Mid-path recursive `**` is unsupported.** An exclusion that does not match may leave files in scope; an overly broad exclusion may hide genuine risk.

## Audit record

For significant decisions, retain the run ID, signed attestation if available, finding details, scanner-health results, baseline and exception changes, approver and remediation ticket. Missing evidence-signing keys produce unsigned runs; verify signing status rather than assuming that a `PASS` result is an authenticated attestation.

To report false positives, see [CONTRIBUTING.md](../CONTRIBUTING.md); do not post private source or sensitive logs in a public issue.

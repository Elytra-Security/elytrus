# Contributing to Elytrus

Elytrus 2026.02 is distributed as a free binary. The engine source repository is private. This public repository accepts documentation feedback, issue reports, and rule contributions; it is **not** the source repository for pull requests against the engine.

## Report a problem

For documentation errors, incorrect findings or missing coverage, open an issue describing the Elytrus version, rule ID, input pattern (sanitized), expected outcome and actual outcome. Do not post credentials, production logs, private source snippets or security exploit details publicly. Send sensitive vulnerability reports to **info@elytrasecurity.com**; see [SECURITY.md](SECURITY.md).

## Public rule contributions

Read [rules/AUTHORING.md](rules/AUTHORING.md) and the [contributed rules guide](rules/contributed/README.md). Add only rules you have the right to share, document the intended detection and remediation, and specify its license. Rule inclusion, test and pack-signing remain controlled by Elytra Security.

The production rules pack bundled with the 2026.02 engine is the signed **2026.01** pack. A pull request to the public rules directory does **not** update that bundled signed pack automatically.

## Documentation contributions

Corrections to installation instructions, configuration examples and known limitations are welcome. Ensure every example matches the current binary release and do not assume unsupported exclusion glob syntax or unimplemented ecosystem coverage.

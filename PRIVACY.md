# Elytrus Privacy Statement

## Local-first operation

Elytrus runs on the user's computer or CI runner. By default the Elytrus engine does not use online vulnerability intelligence. It does not require an Elytrus account or registration, send product telemetry to Elytra Security, or automatically upload source code or evidence bundles to Elytra Security.

Elytrus reads repository content for analysis and writes run records under `.elytrus/`, including evidence, findings and reports. The repository owner controls access to those files, retention, backups and any subsequent sharing.

## Explicit online intelligence

`elytrus gate --online` enables lookups using public vulnerability information sources such as OSV, GitHub Advisories and CISA KEV. Lookup requests can disclose **package names, ecosystems and resolved dependency versions** to the providers, together with ordinary network metadata such as the requesting IP address. This option is off by default. No source-code upload is required for this lookup.

If public services fail or rate-limit the scan, Elytrus reports incomplete coverage. It does not silently substitute an assertion that the software is clean.

## Independently installed scanners

Elytrus orchestrates local third-party scanners. Some tools may download vulnerability databases, update metadata or otherwise connect to external services according to their own configuration and privacy policies. The absence of `--online` does not itself guarantee that every separately installed scanner is network-isolated. Configure those tools and your environment if you require fully air-gapped execution.

## Evidence and sensitive content

Findings and raw scanner outputs are retained locally unless the operator chooses to publish or upload them. Elytrus applies redaction to supported human-readable secret findings, but evidence should still be handled as potentially sensitive. Review and protect evidence directories before placing them in a shared repository or CI artifact store.

## Contact

info@elytrasecurity.com

# Elytrus 2026.02 Configuration

Run `elytrus init` in the repository root to create the initial `.elytrus.yaml`. The engine version is **2026.02**; the bundled signed production rules pack remains **2026.01**. Do not rename the rules-pack version merely to match the engine version.

## Exclusions

Example:

```yaml
global:
  exclude_paths:
    - "generated/**"
    - "vendor/**"
    - "test-results/**"
```

Use exclusions carefully. A broad exclusion removes inspection of the affected content; it is not a substitute for triage or accepted-risk governance. The global exclusion policy is not a promise that every detector (including dependency lockfile discovery) will ignore the same paths.

**Pattern syntax:** exact repository-relative paths, `*` or `?` within a single path segment, or trailing `/**` for a directory and descendants. A pattern such as `src/**/tests/**` **does not work**; mid-path recursive globstar syntax is unsupported in 2026.02. Use explicit depths when needed and confirm coverage in the generated report.

## Gate modes

```sh
elytrus gate                  # offline default
elytrus gate --strict         # strict enforcement
elytrus gate --online         # add public vulnerability intelligence
elytrus gate --strict --online
elytrus gate --strict --new-only
```

There is no configuration setting that makes an unsuccessful advisory lookup equivalent to verified clean coverage. When dependency versions cannot be established or sources fail, Elytrus reports a gap.

## Exception governance

An accepted risk must have a genuine owner, approval and expiry, and should be associated with a specific finding. Time limits are enforced; a pre-existing exception that has expired cannot simply suppress a blocking finding forever.

Example policy limit:

```yaml
governance:
  enabled: true
  max_exception_days: 90
```

Follow [Handling findings](handling-findings.md) before creating an exception; preserve accepted risks across migration.

## Scanner availability

`elytrus doctor` reports the tools found in the execution environment. Scanner health appears in the gate report. Review tool-specific configurations, as external analyzers may download databases or reach external services independently of Elytrus `--online`.

## Privacy, design and stack-specific settings

Use the generated configuration as the authoritative example for settings supported by the installed binary. Review `elytrus --help` and `elytrus explain <RULE-ID>` for available commands and rule intent. The engine does not guarantee that a configuration key from an older guide is supported in every new context.

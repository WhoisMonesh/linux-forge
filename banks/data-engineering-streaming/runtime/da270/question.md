# [Change Request] Debezium Connector JSON: cli (cdc)

Production change ticket **CR-1530** requires bringing **`Debezium Connector JSON: cli (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/cli.json`
- **Required state:** Must enforce **`cdc-cli`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/cli.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

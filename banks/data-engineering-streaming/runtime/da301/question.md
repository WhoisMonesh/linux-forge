# [Change Request] Debezium Connector JSON: ing (cdc)

Production change ticket **CR-9568** requires bringing **`Debezium Connector JSON: ing (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/ing.json`
- **Required state:** Must enforce **`cdc-ing`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/ing.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

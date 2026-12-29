# [Change Request] Debezium Connector JSON: ha (cdc)

Production change ticket **CR-7457** requires bringing **`Debezium Connector JSON: ha (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/ha.json`
- **Required state:** Must enforce **`cdc-ha`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/ha.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

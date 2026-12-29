# [Change Request] Debezium Connector JSON: etl (cdc)

Production change ticket **CR-4003** requires bringing **`Debezium Connector JSON: etl (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/etl.json`
- **Required state:** Must enforce **`cdc-etl`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/etl.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

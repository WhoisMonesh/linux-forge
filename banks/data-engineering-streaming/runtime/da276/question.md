# [Change Request] Debezium Connector JSON: db (cdc)

Production change ticket **CR-3551** requires bringing **`Debezium Connector JSON: db (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/db.json`
- **Required state:** Must enforce **`cdc-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/db.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

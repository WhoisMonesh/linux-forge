# [Change Request] Debezium Connector JSON: docs (cdc)

Production change ticket **CR-2547** requires bringing **`Debezium Connector JSON: docs (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/docs.json`
- **Required state:** Must enforce **`cdc-docs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/docs.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

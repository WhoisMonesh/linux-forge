# [Change Request] Debezium Connector JSON: idx (cdc)

Production change ticket **CR-9061** requires bringing **`Debezium Connector JSON: idx (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/idx.json`
- **Required state:** Must enforce **`cdc-idx`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/idx.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] Debezium Connector JSON: form (cdc)

Production change ticket **CR-4806** requires bringing **`Debezium Connector JSON: form (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/form.json`
- **Required state:** Must enforce **`cdc-form`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/form.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

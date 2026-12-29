# [Change Request] Debezium Connector JSON: adm (cdc)

Production change ticket **CR-4777** requires bringing **`Debezium Connector JSON: adm (cdc)`** back into baseline compliance.

- **Target config:** `/opt/data/debezium/adm.json`
- **Required state:** Must enforce **`cdc-adm`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/debezium/adm.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

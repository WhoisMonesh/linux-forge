# [Compliance Audit Finding] Debezium Connector JSON: file (cdc)

Internal security & reliability review raised finding **AUD-1077** for **Debezium Connector JSON: file (cdc)**.

- **Evidence path:** `/opt/data/debezium/file.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-file`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/file.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

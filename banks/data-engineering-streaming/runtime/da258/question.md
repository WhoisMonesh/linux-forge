# [Compliance Audit Finding] Debezium Connector JSON: batch (cdc)

Internal security & reliability review raised finding **AUD-5494** for **Debezium Connector JSON: batch (cdc)**.

- **Evidence path:** `/opt/data/debezium/batch.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-batch`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/batch.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

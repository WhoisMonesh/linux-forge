# [Compliance Audit Finding] Debezium Connector JSON: fin (cdc)

Internal security & reliability review raised finding **AUD-1860** for **Debezium Connector JSON: fin (cdc)**.

- **Evidence path:** `/opt/data/debezium/fin.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-fin`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/fin.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

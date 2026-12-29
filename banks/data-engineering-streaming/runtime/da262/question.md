# [Compliance Audit Finding] Debezium Connector JSON: bus (cdc)

Internal security & reliability review raised finding **AUD-7370** for **Debezium Connector JSON: bus (cdc)**.

- **Evidence path:** `/opt/data/debezium/bus.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-bus`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/bus.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Debezium Connector JSON: core (cdc)

Internal security & reliability review raised finding **AUD-5962** for **Debezium Connector JSON: core (cdc)**.

- **Evidence path:** `/opt/data/debezium/core.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-core`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/core.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

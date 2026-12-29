# [Compliance Audit Finding] Debezium Connector JSON: edge (cdc)

Internal security & reliability review raised finding **AUD-1084** for **Debezium Connector JSON: edge (cdc)**.

- **Evidence path:** `/opt/data/debezium/edge.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-edge`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/edge.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

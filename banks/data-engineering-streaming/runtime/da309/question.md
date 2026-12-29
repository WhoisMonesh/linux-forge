# [Compliance Audit Finding] Debezium Connector JSON: mesh (cdc)

Internal security & reliability review raised finding **AUD-4816** for **Debezium Connector JSON: mesh (cdc)**.

- **Evidence path:** `/opt/data/debezium/mesh.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-mesh`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/mesh.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

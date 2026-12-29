# [Compliance Audit Finding] Debezium Connector JSON: flow (cdc)

Internal security & reliability review raised finding **AUD-4212** for **Debezium Connector JSON: flow (cdc)**.

- **Evidence path:** `/opt/data/debezium/flow.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-flow`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/flow.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

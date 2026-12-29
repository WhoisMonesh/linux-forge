# [Compliance Audit Finding] Debezium Connector JSON: key (cdc)

Internal security & reliability review raised finding **AUD-6713** for **Debezium Connector JSON: key (cdc)**.

- **Evidence path:** `/opt/data/debezium/key.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-key`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/key.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

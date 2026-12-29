# [Compliance Audit Finding] Debezium Connector JSON: flag (cdc)

Internal security & reliability review raised finding **AUD-1876** for **Debezium Connector JSON: flag (cdc)**.

- **Evidence path:** `/opt/data/debezium/flag.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-flag`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/flag.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Debezium Connector JSON: cert (cdc)

Internal security & reliability review raised finding **AUD-9508** for **Debezium Connector JSON: cert (cdc)**.

- **Evidence path:** `/opt/data/debezium/cert.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-cert`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/cert.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Debezium Connector JSON: acct (cdc)

Internal security & reliability review raised finding **AUD-3068** for **Debezium Connector JSON: acct (cdc)**.

- **Evidence path:** `/opt/data/debezium/acct.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-acct`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/acct.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

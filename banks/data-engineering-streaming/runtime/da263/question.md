# [Compliance Audit Finding] Debezium Connector JSON: cache (cdc)

Internal security & reliability review raised finding **AUD-9012** for **Debezium Connector JSON: cache (cdc)**.

- **Evidence path:** `/opt/data/debezium/cache.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-cache`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/cache.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Debezium Connector JSON: cron (cdc)

Internal security & reliability review raised finding **AUD-6418** for **Debezium Connector JSON: cron (cdc)**.

- **Evidence path:** `/opt/data/debezium/cron.json`
- **Control requirement:** Configuration must explicitly enforce **`cdc-cron`**.

**Acceptance Criteria:**
- Audit `/opt/data/debezium/cron.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Nightly PostgreSQL Dump Cron

Internal security & reliability review raised finding **AUD-9319** for **Nightly PostgreSQL Dump Cron**.

- **Evidence path:** `/etc/cron.d/db-dump`
- **Control requirement:** Configuration must explicitly enforce **`0 1 * * * root /usr/local/bin/db-dump.sh`**.

**Acceptance Criteria:**
- Audit `/etc/cron.d/db-dump`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Monthly Cold Log Archive Cron

Internal security & reliability review raised finding **AUD-8950** for **Monthly Cold Log Archive Cron**.

- **Evidence path:** `/etc/cron.d/archive-logs`
- **Control requirement:** Configuration must explicitly enforce **`0 4 1 * * root /usr/local/bin/archive-logs.sh`**.

**Acceptance Criteria:**
- Audit `/etc/cron.d/archive-logs`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Daily TLS Expiry Check Cron

Internal security & reliability review raised finding **AUD-2459** for **Daily TLS Expiry Check Cron**.

- **Evidence path:** `/etc/cron.d/cert-check`
- **Control requirement:** Configuration must explicitly enforce **`0 4 * * * root /usr/local/bin/cert-check.sh`**.

**Acceptance Criteria:**
- Audit `/etc/cron.d/cert-check`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Suricata Alert Rule: cron (suricata)

Internal security & reliability review raised finding **AUD-4932** for **Suricata Alert Rule: cron (suricata)**.

- **Evidence path:** `/etc/suricata/rules/cron.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe cron`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/cron.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

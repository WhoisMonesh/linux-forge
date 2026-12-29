# [Compliance Audit Finding] Suricata Alert Rule: cms (suricata)

Internal security & reliability review raised finding **AUD-1852** for **Suricata Alert Rule: cms (suricata)**.

- **Evidence path:** `/etc/suricata/rules/cms.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe cms`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/cms.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

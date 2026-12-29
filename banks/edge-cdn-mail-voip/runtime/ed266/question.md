# [Compliance Audit Finding] Suricata Alert Rule: cdn (suricata)

Internal security & reliability review raised finding **AUD-8955** for **Suricata Alert Rule: cdn (suricata)**.

- **Evidence path:** `/etc/suricata/rules/cdn.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe cdn`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/cdn.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

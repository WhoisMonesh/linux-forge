# [Compliance Audit Finding] Suricata Alert Rule: exp (suricata)

Internal security & reliability review raised finding **AUD-7647** for **Suricata Alert Rule: exp (suricata)**.

- **Evidence path:** `/etc/suricata/rules/exp.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe exp`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/exp.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

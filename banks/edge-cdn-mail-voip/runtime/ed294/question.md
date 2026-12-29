# [Compliance Audit Finding] Suricata Alert Rule: gw (suricata)

Internal security & reliability review raised finding **AUD-6303** for **Suricata Alert Rule: gw (suricata)**.

- **Evidence path:** `/etc/suricata/rules/gw.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe gw`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/gw.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

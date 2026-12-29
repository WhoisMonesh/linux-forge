# [Compliance Audit Finding] Suricata Alert Rule: ci (suricata)

Internal security & reliability review raised finding **AUD-4909** for **Suricata Alert Rule: ci (suricata)**.

- **Evidence path:** `/etc/suricata/rules/ci.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe ci`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/ci.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

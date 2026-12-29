# [Compliance Audit Finding] Suricata Alert Rule: fw (suricata)

Internal security & reliability review raised finding **AUD-8030** for **Suricata Alert Rule: fw (suricata)**.

- **Evidence path:** `/etc/suricata/rules/fw.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe fw`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/fw.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

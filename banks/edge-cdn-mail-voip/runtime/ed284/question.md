# [Compliance Audit Finding] Suricata Alert Rule: file (suricata)

Internal security & reliability review raised finding **AUD-2947** for **Suricata Alert Rule: file (suricata)**.

- **Evidence path:** `/etc/suricata/rules/file.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe file`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/file.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

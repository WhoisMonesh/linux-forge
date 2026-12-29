# [Compliance Audit Finding] Suricata Alert Rule: git (suricata)

Internal security & reliability review raised finding **AUD-7343** for **Suricata Alert Rule: git (suricata)**.

- **Evidence path:** `/etc/suricata/rules/git.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe git`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/git.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

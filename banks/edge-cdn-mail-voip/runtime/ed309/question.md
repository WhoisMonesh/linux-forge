# [Compliance Audit Finding] Suricata Alert Rule: mesh (suricata)

Internal security & reliability review raised finding **AUD-7521** for **Suricata Alert Rule: mesh (suricata)**.

- **Evidence path:** `/etc/suricata/rules/mesh.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe mesh`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/mesh.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

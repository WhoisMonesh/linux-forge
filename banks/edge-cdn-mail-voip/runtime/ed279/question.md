# [Compliance Audit Finding] Suricata Alert Rule: edge (suricata)

Internal security & reliability review raised finding **AUD-6165** for **Suricata Alert Rule: edge (suricata)**.

- **Evidence path:** `/etc/suricata/rules/edge.rules`
- **Control requirement:** Configuration must explicitly enforce **`Probe edge`**.

**Acceptance Criteria:**
- Audit `/etc/suricata/rules/edge.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

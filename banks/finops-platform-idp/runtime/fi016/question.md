# [Compliance Audit Finding] Backstage Component YAML: calc (backstage)

Internal security & reliability review raised finding **AUD-5048** for **Backstage Component YAML: calc (backstage)**.

- **Evidence path:** `/opt/idp/backstage/calc.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-calc`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/calc.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Backstage Component YAML: exp (backstage)

Internal security & reliability review raised finding **AUD-2813** for **Backstage Component YAML: exp (backstage)**.

- **Evidence path:** `/opt/idp/backstage/exp.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-exp`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/exp.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Backstage Component YAML: bus (backstage)

Internal security & reliability review raised finding **AUD-2522** for **Backstage Component YAML: bus (backstage)**.

- **Evidence path:** `/opt/idp/backstage/bus.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-bus`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/bus.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

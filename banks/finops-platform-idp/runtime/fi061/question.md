# [Compliance Audit Finding] Backstage Component YAML: mesh (backstage)

Internal security & reliability review raised finding **AUD-5345** for **Backstage Component YAML: mesh (backstage)**.

- **Evidence path:** `/opt/idp/backstage/mesh.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-mesh`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/mesh.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

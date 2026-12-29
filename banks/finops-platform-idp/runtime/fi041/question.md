# [Compliance Audit Finding] Backstage Component YAML: fw (backstage)

Internal security & reliability review raised finding **AUD-7963** for **Backstage Component YAML: fw (backstage)**.

- **Evidence path:** `/opt/idp/backstage/fw.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-fw`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/fw.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

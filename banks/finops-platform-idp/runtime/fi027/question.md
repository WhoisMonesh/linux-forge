# [Compliance Audit Finding] Backstage Component YAML: data (backstage)

Internal security & reliability review raised finding **AUD-4493** for **Backstage Component YAML: data (backstage)**.

- **Evidence path:** `/opt/idp/backstage/data.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-data`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/data.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

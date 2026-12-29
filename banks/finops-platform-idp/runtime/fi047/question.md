# [Compliance Audit Finding] Backstage Component YAML: ha (backstage)

Internal security & reliability review raised finding **AUD-3570** for **Backstage Component YAML: ha (backstage)**.

- **Evidence path:** `/opt/idp/backstage/ha.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-ha`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/ha.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

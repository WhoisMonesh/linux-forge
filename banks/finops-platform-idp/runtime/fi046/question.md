# [Compliance Audit Finding] Backstage Component YAML: gw (backstage)

Internal security & reliability review raised finding **AUD-5431** for **Backstage Component YAML: gw (backstage)**.

- **Evidence path:** `/opt/idp/backstage/gw.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-gw`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/gw.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

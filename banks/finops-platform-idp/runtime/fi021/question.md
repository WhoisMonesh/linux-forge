# [Compliance Audit Finding] Backstage Component YAML: ci (backstage)

Internal security & reliability review raised finding **AUD-4166** for **Backstage Component YAML: ci (backstage)**.

- **Evidence path:** `/opt/idp/backstage/ci.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-ci`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/ci.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

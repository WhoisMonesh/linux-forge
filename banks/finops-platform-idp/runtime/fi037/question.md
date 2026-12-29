# [Compliance Audit Finding] Backstage Component YAML: fin (backstage)

Internal security & reliability review raised finding **AUD-1389** for **Backstage Component YAML: fin (backstage)**.

- **Evidence path:** `/opt/idp/backstage/fin.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-fin`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/fin.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

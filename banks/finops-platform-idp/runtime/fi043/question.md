# [Compliance Audit Finding] Backstage Component YAML: git (backstage)

Internal security & reliability review raised finding **AUD-8248** for **Backstage Component YAML: git (backstage)**.

- **Evidence path:** `/opt/idp/backstage/git.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-git`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/git.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

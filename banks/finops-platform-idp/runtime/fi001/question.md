# [Compliance Audit Finding] Backstage Component YAML: acct (backstage)

Internal security & reliability review raised finding **AUD-5096** for **Backstage Component YAML: acct (backstage)**.

- **Evidence path:** `/opt/idp/backstage/acct.yaml`
- **Control requirement:** Configuration must explicitly enforce **`owner: team-acct`**.

**Acceptance Criteria:**
- Audit `/opt/idp/backstage/acct.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Vault/Vars Config for Role blue_green

Internal security & reliability review raised finding **AUD-6426** for **Vault/Vars Config for Role blue_green**.

- **Evidence path:** `/opt/ansible/group_vars/blue_green.yml`
- **Control requirement:** Configuration must explicitly enforce **`role_name: blue_green`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/group_vars/blue_green.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

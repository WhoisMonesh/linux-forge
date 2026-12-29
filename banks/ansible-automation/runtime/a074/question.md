# [Compliance Audit Finding] Vault/Vars Config for Role user_mgmt

Internal security & reliability review raised finding **AUD-8988** for **Vault/Vars Config for Role user_mgmt**.

- **Evidence path:** `/opt/ansible/group_vars/user_mgmt.yml`
- **Control requirement:** Configuration must explicitly enforce **`role_name: user_mgmt`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/group_vars/user_mgmt.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

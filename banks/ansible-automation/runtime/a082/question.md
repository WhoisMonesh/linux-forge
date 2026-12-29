# [Compliance Audit Finding] Vault/Vars Config for Role swap_setup

Internal security & reliability review raised finding **AUD-2561** for **Vault/Vars Config for Role swap_setup**.

- **Evidence path:** `/opt/ansible/group_vars/swap_setup.yml`
- **Control requirement:** Configuration must explicitly enforce **`role_name: swap_setup`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/group_vars/swap_setup.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

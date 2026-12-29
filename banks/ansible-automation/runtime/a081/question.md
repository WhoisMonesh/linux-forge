# [Compliance Audit Finding] Vault/Vars Config for Role hosts_sync

Internal security & reliability review raised finding **AUD-3739** for **Vault/Vars Config for Role hosts_sync**.

- **Evidence path:** `/opt/ansible/group_vars/hosts_sync.yml`
- **Control requirement:** Configuration must explicitly enforce **`role_name: hosts_sync`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/group_vars/hosts_sync.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

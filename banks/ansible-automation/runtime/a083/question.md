# [Compliance Audit Finding] Vault/Vars Config for Role lvm_storage

Internal security & reliability review raised finding **AUD-4264** for **Vault/Vars Config for Role lvm_storage**.

- **Evidence path:** `/opt/ansible/group_vars/lvm_storage.yml`
- **Control requirement:** Configuration must explicitly enforce **`role_name: lvm_storage`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/group_vars/lvm_storage.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

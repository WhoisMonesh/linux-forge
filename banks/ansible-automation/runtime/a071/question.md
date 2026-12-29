# [Compliance Audit Finding] Vault/Vars Config for Role ufw_policy

Internal security & reliability review raised finding **AUD-4519** for **Vault/Vars Config for Role ufw_policy**.

- **Evidence path:** `/opt/ansible/group_vars/ufw_policy.yml`
- **Control requirement:** Configuration must explicitly enforce **`role_name: ufw_policy`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/group_vars/ufw_policy.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

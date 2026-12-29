# [Compliance Audit Finding] Vault/Vars Config for Role docker_app

Internal security & reliability review raised finding **AUD-7553** for **Vault/Vars Config for Role docker_app**.

- **Evidence path:** `/opt/ansible/group_vars/docker_app.yml`
- **Control requirement:** Configuration must explicitly enforce **`role_name: docker_app`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/group_vars/docker_app.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

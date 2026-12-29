# [Compliance Audit Finding] Ansible: Deploy PostgreSQL Server Playbook

Internal security & reliability review raised finding **AUD-2571** for **Ansible: Deploy PostgreSQL Server Playbook**.

- **Evidence path:** `/opt/ansible/playbooks/install-postgres.yml`
- **Control requirement:** Configuration must explicitly enforce **`postgresql`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/playbooks/install-postgres.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

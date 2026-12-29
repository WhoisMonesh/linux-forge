# [Compliance Audit Finding] Ansible: Deploy Logrotate Policy Playbook

Internal security & reliability review raised finding **AUD-8857** for **Ansible: Deploy Logrotate Policy Playbook**.

- **Evidence path:** `/opt/ansible/playbooks/configure-logrotate.yml`
- **Control requirement:** Configuration must explicitly enforce **`logrotate`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/playbooks/configure-logrotate.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

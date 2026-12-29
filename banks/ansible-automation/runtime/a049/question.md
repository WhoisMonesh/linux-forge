# [Compliance Audit Finding] Ansible: Manage Production Crontab Playbook

Internal security & reliability review raised finding **AUD-8074** for **Ansible: Manage Production Crontab Playbook**.

- **Evidence path:** `/opt/ansible/playbooks/configure-cron.yml`
- **Control requirement:** Configuration must explicitly enforce **`cron`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/playbooks/configure-cron.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

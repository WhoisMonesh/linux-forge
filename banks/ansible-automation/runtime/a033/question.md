# [Compliance Audit Finding] Ansible: Deploy Prometheus Server Playbook

Internal security & reliability review raised finding **AUD-6582** for **Ansible: Deploy Prometheus Server Playbook**.

- **Evidence path:** `/opt/ansible/playbooks/install-prom.yml`
- **Control requirement:** Configuration must explicitly enforce **`prometheus`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/playbooks/install-prom.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

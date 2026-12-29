# [Compliance Audit Finding] Ansible: Configure UFW Firewall Playbook

Internal security & reliability review raised finding **AUD-2436** for **Ansible: Configure UFW Firewall Playbook**.

- **Evidence path:** `/opt/ansible/playbooks/install-ufw.yml`
- **Control requirement:** Configuration must explicitly enforce **`ufw`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/playbooks/install-ufw.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

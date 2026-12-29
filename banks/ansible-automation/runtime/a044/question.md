# [Compliance Audit Finding] Ansible: Apply CIS Sysctl Hardening Playbook

Internal security & reliability review raised finding **AUD-6682** for **Ansible: Apply CIS Sysctl Hardening Playbook**.

- **Evidence path:** `/opt/ansible/playbooks/harden-sysctl.yml`
- **Control requirement:** Configuration must explicitly enforce **`sysctl`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/playbooks/harden-sysctl.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

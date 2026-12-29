# [Compliance Audit Finding] Ansible: Provision LVM Volume Playbook

Internal security & reliability review raised finding **AUD-5450** for **Ansible: Provision LVM Volume Playbook**.

- **Evidence path:** `/opt/ansible/playbooks/configure-lvm.yml`
- **Control requirement:** Configuration must explicitly enforce **`lvcreate`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/playbooks/configure-lvm.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

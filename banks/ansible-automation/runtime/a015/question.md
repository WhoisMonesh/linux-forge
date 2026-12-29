# [Compliance Audit Finding] Build Ansible Inventory for AP-SOUTH

Internal security & reliability review raised finding **AUD-6457** for **Build Ansible Inventory for AP-SOUTH**.

- **Evidence path:** `/opt/ansible/inventories/ap-south/hosts.ini`
- **Control requirement:** Configuration must explicitly enforce **`[ap-south_web]`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/inventories/ap-south/hosts.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

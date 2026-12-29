# [Compliance Audit Finding] Vault/Vars Config for Role elk_shipper

Internal security & reliability review raised finding **AUD-2228** for **Vault/Vars Config for Role elk_shipper**.

- **Evidence path:** `/opt/ansible/group_vars/elk_shipper.yml`
- **Control requirement:** Configuration must explicitly enforce **`role_name: elk_shipper`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/group_vars/elk_shipper.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

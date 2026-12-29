# [Compliance Audit Finding] Build Ansible Inventory for PROD

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Internal security & reliability review raised finding **AUD-7829** for **Build Ansible Inventory for PROD**.

- **Evidence path:** `/opt/ansible/inventories/prod/hosts.ini`
- **Control requirement:** Configuration must explicitly enforce **`[prod_web]`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/inventories/prod/hosts.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Build Ansible Inventory for STAGE

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Internal security & reliability review raised finding **AUD-2886** for **Build Ansible Inventory for STAGE**.

- **Evidence path:** `/opt/ansible/inventories/stage/hosts.ini`
- **Control requirement:** Configuration must explicitly enforce **`[stage_web]`**.

**Acceptance Criteria:**
- Audit `/opt/ansible/inventories/stage/hosts.ini`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

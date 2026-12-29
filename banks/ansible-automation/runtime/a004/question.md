# [On-Call Handoff] Build Ansible Inventory for UAT

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Previous on-call escalated **Build Ansible Inventory for UAT** (`A004`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/inventories/uat/hosts.ini`
- **Goal:** Ensure **`[uat_web]`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/inventories/uat/hosts.ini` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [Change Request] Build Ansible Inventory for PERF

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-4474** requires bringing **`Build Ansible Inventory for PERF`** back into baseline compliance.

- **Target config:** `/opt/ansible/inventories/perf/hosts.ini`
- **Required state:** Must enforce **`[perf_web]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/inventories/perf/hosts.ini` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

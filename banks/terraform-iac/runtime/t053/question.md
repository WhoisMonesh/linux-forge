# [Change Request] Terraform Variable: backup_window (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-2428** requires bringing **`Terraform Variable: backup_window (string)`** back into baseline compliance.

- **Target config:** `/opt/terraform/vars/backup_window.tf`
- **Required state:** Must enforce **`variable "backup_window"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/vars/backup_window.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

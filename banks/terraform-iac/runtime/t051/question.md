# [Change Request] Terraform Variable: app_port (number)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-5548** requires bringing **`Terraform Variable: app_port (number)`** back into baseline compliance.

- **Target config:** `/opt/terraform/vars/app_port.tf`
- **Required state:** Must enforce **`variable "app_port"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/vars/app_port.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

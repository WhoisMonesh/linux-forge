# [Change Request] Terraform Variable: environment (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-5770** requires bringing **`Terraform Variable: environment (string)`** back into baseline compliance.

- **Target config:** `/opt/terraform/vars/environment.tf`
- **Required state:** Must enforce **`variable "environment"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/terraform/vars/environment.tf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# Terraform Variable: ssh_cidr (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`Terraform Variable: ssh_cidr (string)`**. A full configuration file is already staged at **`/opt/terraform/vars/ssh_cidr.tf`**.

**Requirements:**
- Inspect the existing configuration in `/opt/terraform/vars/ssh_cidr.tf` and remediate the misconfigured/drifted setting so that it enforces **`variable "ssh_cidr"`**.
- Preserve the rest of the existing file structure and verify the change before grading.

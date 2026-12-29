# [Compliance Audit Finding] Terraform Variable: eks_version (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-3813** for **Terraform Variable: eks_version (string)**.

- **Evidence path:** `/opt/terraform/vars/eks_version.tf`
- **Control requirement:** Configuration must explicitly enforce **`variable "eks_version"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/vars/eks_version.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

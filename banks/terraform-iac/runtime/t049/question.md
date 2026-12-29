# [SEV-2 Alert] Terraform Variable: cost_center (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **Terraform Variable: cost_center (string)** (`T049`) after a routine config audit.

- **Affected file:** `/opt/terraform/vars/cost_center.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`variable "cost_center"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/vars/cost_center.tf` and remediate the faulty directive so **`variable "cost_center"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

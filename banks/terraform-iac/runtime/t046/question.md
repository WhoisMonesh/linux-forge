# [SEV-2 Alert] Terraform Variable: log_retention_days (number)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **Terraform Variable: log_retention_days (number)** (`T046`) after a routine config audit.

- **Affected file:** `/opt/terraform/vars/log_retention_days.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`variable "log_retention_days"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/vars/log_retention_days.tf` and remediate the faulty directive so **`variable "log_retention_days"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Terraform Variable: multi_az (bool)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **Terraform Variable: multi_az (bool)** (`T054`) after a routine config audit.

- **Affected file:** `/opt/terraform/vars/multi_az.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`variable "multi_az"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/vars/multi_az.tf` and remediate the faulty directive so **`variable "multi_az"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

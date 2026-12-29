# [SEV-2 Alert] Terraform Variable: kms_rotation (bool)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **Terraform Variable: kms_rotation (bool)** (`T055`) after a routine config audit.

- **Affected file:** `/opt/terraform/vars/kms_rotation.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`variable "kms_rotation"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/vars/kms_rotation.tf` and remediate the faulty directive so **`variable "kms_rotation"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Terraform Module Call: sns_topic

Automated health checks flagged **Terraform Module Call: sns_topic** (`T078`) after a routine config audit.

- **Affected file:** `/opt/terraform/modules/sns_topic/main.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`module "sns_topic"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/modules/sns_topic/main.tf` and remediate the faulty directive so **`module "sns_topic"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

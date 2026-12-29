# [SEV-2 Alert] Terraform Module Call: sqs_queue

Automated health checks flagged **Terraform Module Call: sqs_queue** (`T077`) after a routine config audit.

- **Affected file:** `/opt/terraform/modules/sqs_queue/main.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`module "sqs_queue"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/modules/sqs_queue/main.tf` and remediate the faulty directive so **`module "sqs_queue"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

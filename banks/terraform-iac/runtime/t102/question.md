# [SEV-2 Alert] TF Security Group: Backend API 8080 SG

Automated health checks flagged **TF Security Group: Backend API 8080 SG** (`T102`) after a routine config audit.

- **Affected file:** `/opt/terraform/security/sg_app_8080.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`from_port = 8080`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/security/sg_app_8080.tf` and remediate the faulty directive so **`from_port = 8080`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

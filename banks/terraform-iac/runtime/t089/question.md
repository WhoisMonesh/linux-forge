# [SEV-2 Alert] TF Security Group: HTTPS-Only Ingress Security Group

Automated health checks flagged **TF Security Group: HTTPS-Only Ingress Security Group** (`T089`) after a routine config audit.

- **Affected file:** `/opt/terraform/security/sg_https_only.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`from_port = 443`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/security/sg_https_only.tf` and remediate the faulty directive so **`from_port = 443`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

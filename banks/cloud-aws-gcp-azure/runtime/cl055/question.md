# [SEV-2 Alert] AWS IAM Least-Privilege Policy for oasis

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **AWS IAM Least-Privilege Policy for oasis** (`CL055`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/iam/oasis.json`
- **Symptom:** Service compliance verification failed because the expected setting **`arn:aws:s3:::oasis-bucket/*`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/iam/oasis.json` and remediate the faulty directive so **`arn:aws:s3:::oasis-bucket/*`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

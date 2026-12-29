# [SEV-2 Alert] AWS IAM Least-Privilege Policy for origin

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **AWS IAM Least-Privilege Policy for origin** (`CL058`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/iam/origin.json`
- **Symptom:** Service compliance verification failed because the expected setting **`arn:aws:s3:::origin-bucket/*`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/iam/origin.json` and remediate the faulty directive so **`arn:aws:s3:::origin-bucket/*`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

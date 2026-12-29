# [SEV-2 Alert] AWS IAM Least-Privilege Policy for theta

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Automated health checks flagged **AWS IAM Least-Privilege Policy for theta** (`CL007`) after a routine config audit.

- **Affected file:** `/opt/cloud/aws/iam/theta.json`
- **Symptom:** Service compliance verification failed because the expected setting **`arn:aws:s3:::theta-bucket/*`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/aws/iam/theta.json` and remediate the faulty directive so **`arn:aws:s3:::theta-bucket/*`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

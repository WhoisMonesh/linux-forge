# [SEV-2 Alert] On-Call Incident Runbook: iam (runbook)

Automated health checks flagged **On-Call Incident Runbook: iam (runbook)** (`SR236`) after a routine config audit.

- **Affected file:** `/opt/sre/runbooks/iam.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Runbook: iam`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/runbooks/iam.md` and remediate the faulty directive so **`Runbook: iam`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

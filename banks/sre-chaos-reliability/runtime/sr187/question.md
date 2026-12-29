# [SEV-2 Alert] On-Call Incident Runbook: acct (runbook)

Automated health checks flagged **On-Call Incident Runbook: acct (runbook)** (`SR187`) after a routine config audit.

- **Affected file:** `/opt/sre/runbooks/acct.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Runbook: acct`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/runbooks/acct.md` and remediate the faulty directive so **`Runbook: acct`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

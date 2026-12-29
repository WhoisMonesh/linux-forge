# [SEV-2 Alert] On-Call Incident Runbook: fw (runbook)

Automated health checks flagged **On-Call Incident Runbook: fw (runbook)** (`SR227`) after a routine config audit.

- **Affected file:** `/opt/sre/runbooks/fw.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Runbook: fw`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/runbooks/fw.md` and remediate the faulty directive so **`Runbook: fw`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

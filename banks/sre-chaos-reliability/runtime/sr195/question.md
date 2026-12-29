# [SEV-2 Alert] On-Call Incident Runbook: bak (runbook)

Automated health checks flagged **On-Call Incident Runbook: bak (runbook)** (`SR195`) after a routine config audit.

- **Affected file:** `/opt/sre/runbooks/bak.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Runbook: bak`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/runbooks/bak.md` and remediate the faulty directive so **`Runbook: bak`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

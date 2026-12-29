# [SEV-2 Alert] On-Call Incident Runbook: calc (runbook)

Automated health checks flagged **On-Call Incident Runbook: calc (runbook)** (`SR202`) after a routine config audit.

- **Affected file:** `/opt/sre/runbooks/calc.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Runbook: calc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/runbooks/calc.md` and remediate the faulty directive so **`Runbook: calc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

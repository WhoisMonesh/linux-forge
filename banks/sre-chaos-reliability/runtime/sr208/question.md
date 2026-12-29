# [SEV-2 Alert] On-Call Incident Runbook: cli (runbook)

Automated health checks flagged **On-Call Incident Runbook: cli (runbook)** (`SR208`) after a routine config audit.

- **Affected file:** `/opt/sre/runbooks/cli.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Runbook: cli`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/runbooks/cli.md` and remediate the faulty directive so **`Runbook: cli`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

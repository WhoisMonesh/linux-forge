# [SEV-2 Alert] On-Call Incident Runbook: gql (runbook)

Automated health checks flagged **On-Call Incident Runbook: gql (runbook)** (`SR230`) after a routine config audit.

- **Affected file:** `/opt/sre/runbooks/gql.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Runbook: gql`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/runbooks/gql.md` and remediate the faulty directive so **`Runbook: gql`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

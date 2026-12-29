# [SEV-2 Alert] On-Call Incident Runbook: grpc (runbook)

Automated health checks flagged **On-Call Incident Runbook: grpc (runbook)** (`SR231`) after a routine config audit.

- **Affected file:** `/opt/sre/runbooks/grpc.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Runbook: grpc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/runbooks/grpc.md` and remediate the faulty directive so **`Runbook: grpc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

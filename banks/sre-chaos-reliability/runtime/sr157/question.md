# [SEV-2 Alert] Error Budget Policy: evt (slo)

Automated health checks flagged **Error Budget Policy: evt (slo)** (`SR157`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/evt.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: evt`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/evt.yaml` and remediate the faulty directive so **`service: evt`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

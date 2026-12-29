# [SEV-2 Alert] Error Budget Policy: core (slo)

Automated health checks flagged **Error Budget Policy: core (slo)** (`SR148`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/core.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: core`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/core.yaml` and remediate the faulty directive so **`service: core`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

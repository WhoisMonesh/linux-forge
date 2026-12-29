# [SEV-2 Alert] Error Budget Policy: geo (slo)

Automated health checks flagged **Error Budget Policy: geo (slo)** (`SR166`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/geo.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: geo`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/geo.yaml` and remediate the faulty directive so **`service: geo`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

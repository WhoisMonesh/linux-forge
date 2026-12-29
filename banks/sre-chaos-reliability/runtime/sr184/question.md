# [SEV-2 Alert] Error Budget Policy: map (slo)

Automated health checks flagged **Error Budget Policy: map (slo)** (`SR184`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/map.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: map`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/map.yaml` and remediate the faulty directive so **`service: map`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

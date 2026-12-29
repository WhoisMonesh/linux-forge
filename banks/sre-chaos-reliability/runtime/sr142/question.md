# [SEV-2 Alert] Error Budget Policy: cdn (slo)

Automated health checks flagged **Error Budget Policy: cdn (slo)** (`SR142`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/cdn.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: cdn`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/cdn.yaml` and remediate the faulty directive so **`service: cdn`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

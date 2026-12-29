# [SEV-2 Alert] Error Budget Policy: gw (slo)

Automated health checks flagged **Error Budget Policy: gw (slo)** (`SR170`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/gw.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: gw`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/gw.yaml` and remediate the faulty directive so **`service: gw`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

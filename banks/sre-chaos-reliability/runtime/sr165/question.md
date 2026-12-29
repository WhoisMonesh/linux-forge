# [SEV-2 Alert] Error Budget Policy: fw (slo)

Automated health checks flagged **Error Budget Policy: fw (slo)** (`SR165`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/fw.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: fw`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/fw.yaml` and remediate the faulty directive so **`service: fw`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

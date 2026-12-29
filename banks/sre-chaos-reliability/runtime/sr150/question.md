# [SEV-2 Alert] Error Budget Policy: cron (slo)

Automated health checks flagged **Error Budget Policy: cron (slo)** (`SR150`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/cron.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: cron`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/cron.yaml` and remediate the faulty directive so **`service: cron`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

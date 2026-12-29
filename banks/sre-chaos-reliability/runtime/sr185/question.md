# [SEV-2 Alert] Error Budget Policy: mesh (slo)

Automated health checks flagged **Error Budget Policy: mesh (slo)** (`SR185`) after a routine config audit.

- **Affected file:** `/opt/sre/budgets/mesh.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`service: mesh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/budgets/mesh.yaml` and remediate the faulty directive so **`service: mesh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

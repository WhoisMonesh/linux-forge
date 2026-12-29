# [SEV-2 Alert] FinOps Budget Policy: api (finops)

Automated health checks flagged **FinOps Budget Policy: api (finops)** (`FI252`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/api.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: api`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/api.yaml` and remediate the faulty directive so **`team: api`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

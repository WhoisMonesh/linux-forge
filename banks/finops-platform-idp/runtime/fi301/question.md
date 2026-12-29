# [SEV-2 Alert] FinOps Budget Policy: ing (finops)

Automated health checks flagged **FinOps Budget Policy: ing (finops)** (`FI301`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/ing.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: ing`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/ing.yaml` and remediate the faulty directive so **`team: ing`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] FinOps Budget Policy: app (finops)

Automated health checks flagged **FinOps Budget Policy: app (finops)** (`FI253`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/app.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: app`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/app.yaml` and remediate the faulty directive so **`team: app`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

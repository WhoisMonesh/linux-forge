# [SEV-2 Alert] FinOps Budget Policy: batch (finops)

Automated health checks flagged **FinOps Budget Policy: batch (finops)** (`FI258`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/batch.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: batch`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/batch.yaml` and remediate the faulty directive so **`team: batch`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

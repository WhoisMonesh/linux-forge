# [SEV-2 Alert] FinOps Budget Policy: etl (finops)

Automated health checks flagged **FinOps Budget Policy: etl (finops)** (`FI280`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/etl.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: etl`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/etl.yaml` and remediate the faulty directive so **`team: etl`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

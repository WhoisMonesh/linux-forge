# [SEV-2 Alert] FinOps Budget Policy: data (finops)

Automated health checks flagged **FinOps Budget Policy: data (finops)** (`FI275`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/data.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: data`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/data.yaml` and remediate the faulty directive so **`team: data`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

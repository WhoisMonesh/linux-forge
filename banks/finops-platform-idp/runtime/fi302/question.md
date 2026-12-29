# [SEV-2 Alert] FinOps Budget Policy: inv (finops)

Automated health checks flagged **FinOps Budget Policy: inv (finops)** (`FI302`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/inv.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: inv`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/inv.yaml` and remediate the faulty directive so **`team: inv`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

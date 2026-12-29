# [SEV-2 Alert] FinOps Budget Policy: mesh (finops)

Automated health checks flagged **FinOps Budget Policy: mesh (finops)** (`FI309`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/mesh.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: mesh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/mesh.yaml` and remediate the faulty directive so **`team: mesh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

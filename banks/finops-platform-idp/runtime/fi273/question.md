# [SEV-2 Alert] FinOps Budget Policy: crm (finops)

Automated health checks flagged **FinOps Budget Policy: crm (finops)** (`FI273`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/crm.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: crm`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/crm.yaml` and remediate the faulty directive so **`team: crm`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

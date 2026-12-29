# [SEV-2 Alert] FinOps Budget Policy: bill (finops)

Automated health checks flagged **FinOps Budget Policy: bill (finops)** (`FI259`) after a routine config audit.

- **Affected file:** `/opt/idp/finops/bill.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`team: bill`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/finops/bill.yaml` and remediate the faulty directive so **`team: bill`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

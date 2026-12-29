# [SEV-2 Alert] Crossplane Resource Claim: db (xplane)

Automated health checks flagged **Crossplane Resource Claim: db (xplane)** (`FI090`) after a routine config audit.

- **Affected file:** `/opt/idp/crossplane/db.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: db-db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/crossplane/db.yaml` and remediate the faulty directive so **`name: db-db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

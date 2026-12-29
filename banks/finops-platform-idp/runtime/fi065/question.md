# [SEV-2 Alert] Crossplane Resource Claim: alert (xplane)

Automated health checks flagged **Crossplane Resource Claim: alert (xplane)** (`FI065`) after a routine config audit.

- **Affected file:** `/opt/idp/crossplane/alert.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: alert-db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/crossplane/alert.yaml` and remediate the faulty directive so **`name: alert-db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

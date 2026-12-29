# [SEV-2 Alert] Crossplane Resource Claim: cert (xplane)

Automated health checks flagged **Crossplane Resource Claim: cert (xplane)** (`FI081`) after a routine config audit.

- **Affected file:** `/opt/idp/crossplane/cert.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: cert-db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/crossplane/cert.yaml` and remediate the faulty directive so **`name: cert-db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
